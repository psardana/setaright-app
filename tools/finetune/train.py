#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
"""Fine-tune the local reply model with LoRA, and merge the result.

Runs on a Mac with Apple silicon and `mlx-lm`. Two steps:

  train.py train --model DIR --data DIR --out DIR     learns small extra matrices (LoRA)
  train.py merge --model DIR --adapter DIR --out DIR  adds them to the original weights

`--data` holds train.jsonl and valid.jsonl, in the format that
`setaright dataset export` writes: one object per line with `messages`
(system, user, assistant). The model only learns from the assistant's answer;
the prompt is read but not scored.
"""

import argparse
import json
import math
import random
import shutil
import time
from pathlib import Path

import mlx.core as mx
import mlx.nn as nn
import mlx.optimizers as optim
from mlx.utils import tree_flatten, tree_map
from mlx_lm import load
from mlx_lm.models.base import create_causal_mask
from mlx_lm.tuner.utils import linear_to_lora_layers

KEYS = [
    "self_attn.q_proj",
    "self_attn.k_proj",
    "self_attn.v_proj",
    "self_attn.o_proj",
    "mlp.gate_proj",
    "mlp.up_proj",
    "mlp.down_proj",
]
PAD_TO = 64
ROOM = 3600  # tokens of e-mail and answer in one batch, about 40 GB


def read_jsonl(path):
    return [json.loads(line) for line in Path(path).read_text().splitlines() if line.strip()]


# llama-server's Gemma 4 chat format turns the app's JSON schema into a
# grammar that only allows the answer inside a ```json fence (after an
# optional thought block). A model trained on bare JSON wants to start with
# `{`, which that grammar forbids, so it is pushed onto another path: in the
# 4-bit file mostly an empty thought block and then the fence, in the 8-bit
# file the thought marker spelled out as plain text, which never closes, so
# the answer runs to the token limit. Training on the fenced form matches
# what the server accepts.
FENCED = "```json\n{}\n```"


def encode(tokenizer, record, answer_format="fenced"):
    """(tokens, length of the prompt) for one record."""
    messages = record["messages"]
    prompt = tokenizer.apply_chat_template(
        messages[:2], add_generation_prompt=True, enable_thinking=False, tokenize=False
    )
    start = tokenizer.encode(prompt, add_special_tokens=False)
    text = messages[2]["content"]
    if answer_format == "fenced":
        text = FENCED.format(text)
    answer = tokenizer.encode(text + "<turn|>", add_special_tokens=False)
    return start + answer, len(start)


def shared_start(items):
    """How many tokens all the items have in common at the start, inside the prompt."""
    first = min(tokens for tokens, _ in items)
    last = max(tokens for tokens, _ in items)
    n = 0
    end = min(length for _, length in items) - 1
    while n < end and first[n] == last[n]:
        n += 1
    return n


def group(items):
    """Items whose instructions are the same, each with the length of that shared start.

    The instructions make up most of every prompt. Items with the same ones go
    into the same batch, so that they are worked through once per batch.
    """
    groups = {}
    for item in items:
        groups.setdefault(tuple(item[0][:700]), []).append(item)
    return [(shared_start(members), members) for members in groups.values()]


def make_batches(groups, size, rng):
    """Batches of similar length with the same instructions, in random order."""
    batches = []
    for start, members in groups:
        members = members[:]
        rng.shuffle(members)
        members.sort(key=lambda i: len(i[0]) // PAD_TO)
        rows = []
        for item in members:
            # Long e-mails go into smaller batches, so that the memory holds.
            if len(rows) == size or (len(rows) + 1) * (len(item[0]) - start) > ROOM:
                if rows:
                    batches.append((start, rows))
                rows = []
            rows.append(item)
        batches.append((start, rows))
    rng.shuffle(batches)
    return batches


def collate(start, rows):
    width = PAD_TO * math.ceil(max(len(t) - start for t, _ in rows) / PAD_TO)
    answer_width = 16 * math.ceil(max(len(t) - n for t, n in rows) / 16)
    rest, first, targets, mask = [], [], [], []
    for tokens, n in rows:
        rest.append(tokens[start:] + [0] * (width - len(tokens) + start))
        # The token at position p is predicted from position p - 1.
        first.append(n - 1 - start)
        empty = [0] * (answer_width - (len(tokens) - n))
        targets.append(tokens[n:] + empty)
        mask.append([1] * (len(tokens) - n) + empty)
    return (
        mx.array([rows[0][0][:start]]),
        mx.array(rest),
        mx.array(first),
        mx.array(targets),
        mx.array(mask),
    )


class Joined:
    """Puts the shared start's keys and values in front of each e-mail's own."""

    def __init__(self, keys_values, offset):
        self.keys_values = keys_values
        self.offset = offset

    def update_and_fetch(self, keys, values):
        def join(shared, own):
            shared = mx.broadcast_to(shared, (own.shape[0], *shared.shape[1:]))
            return mx.concatenate([shared, own], axis=2)

        return join(self.keys_values[0], keys), join(self.keys_values[1], values)


def answer_logits(model, start, rest, first, width):
    """The model's predictions for the answer tokens only.

    Gives the same numbers as running the whole model on every full prompt, but
    leaves out work that cannot change the answer:
    - the shared start is computed once for the whole batch;
    - the upper layers of this model keep no keys and values of their own, they
      read those of the lower layers. So there only the answer's positions count.
    """
    text = model.language_model
    inner = text.model
    size, length = rest.shape
    offset = start.shape[1]
    window = inner.window_size
    masks = {
        "full_attention": create_causal_mask(length, offset),
        "sliding_attention": create_causal_mask(length, offset, window_size=window),
    }
    start_masks = {
        "full_attention": create_causal_mask(offset),
        "sliding_attention": create_causal_mask(offset, window_size=window),
    }

    def embed(tokens):
        h = inner.embed_tokens(tokens)
        extra = inner._get_per_layer_inputs(tokens, h)
        h = h * inner.embed_scale
        return h, inner._project_per_layer_inputs(h, extra)

    h_start, extra_start = embed(start)
    h, extra = embed(rest)
    kept = {}
    own = sum(layer.self_attn.has_kv for layer in inner.layers)
    places = mx.minimum(first[:, None] + mx.arange(width), length - 1)
    for i, layer in enumerate(inner.layers):
        kind = layer.layer_type
        if i < own:
            h_start, start_kv, _ = layer(h_start, start_masks[kind], None, extra_start[:, :, i])
            h, kept[i], _ = layer(h, masks[kind], Joined(start_kv, offset), extra[:, :, i])
            continue
        if i == own:
            h = mx.take_along_axis(h, places[..., None], axis=1)
            extra = mx.take_along_axis(extra, places[..., None, None], axis=1)
            masks = {name: mask[places][:, None] for name, mask in masks.items()}
        h, _, _ = layer(
            h,
            masks[kind],
            None,
            extra[:, :, i],
            shared_kv=kept[inner.previous_kvs[i]],
            offset=offset + first,
        )
    logits = inner.embed_tokens.as_linear(inner.norm(h)).astype(mx.float32)
    cap = text.final_logit_softcapping
    return logits if cap is None else mx.tanh(logits / cap) * cap


def loss_fn(model, start, rest, first, targets, mask):
    logits = answer_logits(model, start, rest, first, targets.shape[1])
    losses = nn.losses.cross_entropy(logits, targets) * mask
    count = mask.sum()
    return losses.sum() / count, count


def check_shortcut(model, groups):
    """Stops if the shortcut in `answer_logits` and the plain model disagree.

    In 32-bit numbers both give the same probabilities to about 0.002. In the
    16-bit numbers used here, a token the model is unsure about can differ more
    by rounding alone, so the average over the answer counts.
    """
    for start, members in groups:
        rows = members[:2]
        batch = collate(start, rows)
        quick = answer_logits(model, *batch[:3], batch[3].shape[1])
        for i, (tokens, n) in enumerate(rows):
            plain = model(mx.array([tokens[:-1]]))[0, n - 1 :].astype(mx.float32)
            ours = quick[i, : len(tokens) - n]
            gap = mx.abs(mx.softmax(plain, -1) - mx.softmax(ours, -1)).max(-1)
            difference = gap.mean().item()
            same = (mx.argmax(plain, -1) == mx.argmax(ours, -1)).mean().item()
            print(f"shortcut check: mean difference {difference:.4f}, same choice {same:.3f}")
            if difference > 0.03 or same < 0.9:
                raise SystemExit("the shortcut does not match the plain model")


def validation_loss(model, groups, size):
    model.eval()
    total, count = 0.0, 0
    for start, rows in make_batches(groups, size, random.Random(0)):
        loss, n = loss_fn(model, *collate(start, rows))
        total += loss.item() * n.item()
        count += n.item()
    model.train()
    return total / count


def save_adapter(model, out, name, settings):
    weights = dict(tree_flatten(model.trainable_parameters()))
    mx.save_safetensors(str(out / f"{name}.safetensors"), weights)
    (out / "settings.json").write_text(json.dumps(settings, indent=2) + "\n")


def train(args):
    # MLX keeps freed buffers for reuse. Unbounded, that cache grew to twice
    # the working memory and pushed the Mac into swap; a small cap costs little.
    mx.set_cache_limit(int(args.cache_gb * 1e9))
    out = Path(args.out)
    out.mkdir(parents=True)
    rng = random.Random(args.seed)
    mx.random.seed(args.seed)
    model, tokenizer = load(args.model)
    model.freeze()
    linear_to_lora_layers(
        model,
        len(model.layers),
        {"rank": args.rank, "scale": args.scale, "dropout": args.dropout, "keys": KEYS},
    )
    data = Path(args.data)
    train_items = [encode(tokenizer, r, args.answer) for r in read_jsonl(data / "train.jsonl")]
    valid_items = [encode(tokenizer, r, args.answer) for r in read_jsonl(data / "valid.jsonl")]
    train_items = [i for i in train_items if len(i[0]) <= args.max_tokens]
    valid_items = [i for i in valid_items if len(i[0]) <= args.max_tokens]
    train_groups, valid_groups = group(train_items), group(valid_items)
    model.eval()
    check_shortcut(model, train_groups)
    steps_per_epoch = len(make_batches(train_groups, args.batch, random.Random(0))) // args.accumulate
    steps = args.steps or round(args.epochs * steps_per_epoch)
    warmup = max(1, steps // 20)
    schedule = optim.join_schedules(
        [
            optim.linear_schedule(args.rate / 10, args.rate, warmup),
            optim.cosine_decay(args.rate, max(1, steps - warmup), args.rate / 20),
        ],
        [warmup],
    )
    optimizer = optim.AdamW(learning_rate=schedule, weight_decay=0.01)
    settings = {k: v for k, v in vars(args).items() if k != "run"}
    settings.update(
        steps=steps,
        train_examples=len(train_items),
        valid_examples=len(valid_items),
        trained_numbers=sum(v.size for _, v in tree_flatten(model.trainable_parameters())),
        longest=max(len(t) for t, _ in train_items),
        mean_tokens=sum(len(t) for t, _ in train_items) / len(train_items),
    )
    log = (out / "log.jsonl").open("w")

    def note(**row):
        log.write(json.dumps(row) + "\n")
        log.flush()
        print(row, flush=True)

    note(**settings)
    loss_and_grad = nn.value_and_grad(model, loss_fn)
    state = [model.state, optimizer.state, mx.random.state]

    def step(*batch):
        (loss, _), grads = loss_and_grad(model, *batch)
        grads, norm = optim.clip_grad_norm(grads, 1.0)
        optimizer.update(model, grads)
        return loss, norm

    def gradients(*batch):
        (loss, _), grads = loss_and_grad(model, *batch)
        return loss, grads

    def apply(grads):
        grads, norm = optim.clip_grad_norm(grads, 1.0)
        optimizer.update(model, grads)
        return norm

    pending, pending_losses = None, []

    model.train()
    best = None
    started = time.time()
    done, recent = 0, []
    stop = False

    def validate():
        nonlocal best
        value = validation_loss(model, valid_groups, args.batch)
        note(step=done, valid_loss=round(value, 5), minutes=round((time.time() - started) / 60, 1))
        if best is None or value < best:
            best = value
            if done:
                save_adapter(model, out, "best", settings)

    validate()
    while done < steps and not stop:
        for start, rows in make_batches(train_groups, args.batch, rng):
            if args.accumulate > 1:
                # Smaller batches whose gradients are averaged before one
                # update: the same step as one batch of batch * accumulate,
                # with less memory.
                loss, grads = gradients(*collate(start, rows))
                pending = grads if pending is None else tree_map(mx.add, pending, grads)
                mx.eval(loss, pending)
                pending_losses.append(loss.item())
                if len(pending_losses) < args.accumulate:
                    continue
                norm = apply(tree_map(lambda g: g / len(pending_losses), pending))
                mx.eval(norm, state)
                recent.append(sum(pending_losses) / len(pending_losses))
                pending, pending_losses = None, []
            else:
                loss, norm = step(*collate(start, rows))
                mx.eval(loss, norm, state)
                recent.append(loss.item())
            done += 1
            if not math.isfinite(recent[-1]):
                raise SystemExit(f"the loss is not a number at step {done}")
            if done % args.report == 0:
                minutes = (time.time() - started) / 60
                note(
                    step=done,
                    of=steps,
                    loss=round(sum(recent) / len(recent), 5),
                    minutes=round(minutes, 1),
                    memory_gb=round(mx.get_peak_memory() / 1e9, 1),
                )
                recent = []
            if done % args.validate == 0 and done < steps:
                validate()
            if args.max_minutes and (time.time() - started) / 60 > args.max_minutes:
                note(stopped_for_time=True, step=done)
                stop = True
            if done >= steps or stop:
                break
    validate()
    save_adapter(model, out, "last", settings)


def copy_settings(source, out):
    """Copies the tokenizer and settings files, in the form the GGUF converter reads."""
    for file in source.iterdir():
        if file.suffix in (".json", ".jinja"):
            shutil.copy(file, out / file.name)
    path = out / "tokenizer_config.json"
    config = json.loads(path.read_text())
    extra = config.pop("extra_special_tokens", None)
    if isinstance(extra, list):  # older versions of the library want another name
        config["additional_special_tokens"] = extra
    elif extra is not None:
        config["extra_special_tokens"] = extra
    path.write_text(json.dumps(config, indent=2, ensure_ascii=False) + "\n")


def merge(args):
    """Adds the adapter to the original weights, under their original names."""
    source, out = Path(args.model), Path(args.out)
    adapter_dir = Path(args.adapter)
    scale = json.loads((adapter_dir / "settings.json").read_text())["scale"]
    adapter = mx.load(str(adapter_dir / f"{args.name}.safetensors"))
    out.mkdir(parents=True)
    weights = mx.load(str(source / "model.safetensors"))
    changed = 0
    for key in sorted(k for k in adapter if k.endswith(".lora_a")):
        base = key.removesuffix(".lora_a")
        name = base.replace("language_model.model.", "model.language_model.", 1) + ".weight"
        old = weights[name]
        delta = scale * (adapter[base + ".lora_b"].T @ adapter[key].T)
        assert delta.shape == old.shape, (name, delta.shape, old.shape)
        weights[name] = (old.astype(mx.float32) + delta).astype(old.dtype)
        mx.eval(weights[name])
        changed += 1
    assert changed * 2 == len(adapter), "some of the adapter was not used"
    mx.save_safetensors(str(out / "model.safetensors"), weights, metadata={"format": "pt"})
    copy_settings(source, out)
    print(f"{changed} weight matrices changed, written to {out}")


def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    commands = parser.add_subparsers(required=True)
    p = commands.add_parser("train")
    p.add_argument("--model", required=True)
    p.add_argument("--data", required=True)
    p.add_argument("--out", required=True)
    p.add_argument("--rank", type=int, default=16)
    p.add_argument("--scale", type=float, default=2.0)
    p.add_argument("--dropout", type=float, default=0.05)
    p.add_argument("--rate", type=float, default=1e-4)
    p.add_argument("--batch", type=int, default=8)
    p.add_argument("--answer", choices=["fenced", "bare"], default="fenced", help="answer inside a ```json fence, as llama-server's grammar wants, or bare JSON (runs 1 and 2)")
    p.add_argument("--cache-gb", type=float, default=2, help="memory MLX may keep for reuse")
    p.add_argument("--accumulate", type=int, default=1, help="average this many batches per update, to save memory")
    p.add_argument("--epochs", type=float, default=2)
    p.add_argument("--steps", type=int, default=0, help="instead of --epochs")
    p.add_argument("--max-tokens", type=int, default=4096, help="leave out longer examples")
    p.add_argument("--max-minutes", type=float, default=0, help="stop and save after this time")
    p.add_argument("--report", type=int, default=20)
    p.add_argument("--validate", type=int, default=200)
    p.add_argument("--seed", type=int, default=1)
    p.set_defaults(run=train)
    p = commands.add_parser("merge")
    p.add_argument("--model", required=True)
    p.add_argument("--adapter", required=True)
    p.add_argument("--name", default="best")
    p.add_argument("--out", required=True)
    p.set_defaults(run=merge)
    args = parser.parse_args()
    args.run(args)


if __name__ == "__main__":
    main()
