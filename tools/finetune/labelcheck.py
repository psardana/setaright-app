#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
"""A second opinion on the labels of made-up e-mails.

  labelcheck.py ask     --data FOLDER --out CHECK   writes CHECK/requests.jsonl
  labelcheck.py compare --data FOLDER --out CHECK   reads CHECK/answers.jsonl, writes the split

Another model gets each e-mail twice with the app's own instructions, once with
the labels in normal and once in reversed order. It does not see the label the
e-mail was written for. An example is left out only if both answers differ from
that label: one miss can be the reader's mistake, and examples that are hard but
right are the ones worth learning from.

`compare` writes CHECK/train.jsonl and CHECK/valid.jsonl for train.py, and
CHECK/disagree.jsonl with everything left out.
"""

import argparse
import json
import random
import subprocess
from collections import Counter
from pathlib import Path


def read(path):
    return [json.loads(line) for line in open(path) if line.strip()]


def write(path, rows):
    with open(path, "w") as f:
        for row in rows:
            f.write(json.dumps(row, ensure_ascii=False) + "\n")


def ask(args):
    out = Path(args.out)
    out.mkdir(parents=True, exist_ok=True)
    prompts = {}
    for order, flag in (("n", []), ("r", ["--reversed"])):
        run = subprocess.run([args.setaright, "dataset", "prompt", *flag], capture_output=True, text=True, check=True)
        prompts[order] = run.stdout.strip()
    statuses = sorted({r["status"] for r in read(Path(args.data) / "records.jsonl")})
    schema = {"type": "object", "additionalProperties": False, "required": ["evidence", "status"],
              "properties": {"evidence": {"type": "string"}, "status": {"type": "string", "enum": statuses}}}
    rows = [{"id": f"{r['id']}-{order}", "system": prompt, "user": r["messages"][1]["content"], "schema": schema}
            for order, prompt in prompts.items() for r in read(Path(args.data) / "records.jsonl")]
    write(out / "requests.jsonl", rows)
    print(f"{len(rows)} requests")


def compare(args):
    out = Path(args.out)
    said = {}
    for a in read(out / "answers.jsonl"):
        name, order = a["id"].rsplit("-", 1)
        try:
            said.setdefault(name, {})[order] = json.loads(a["text"])["status"]
        except (ValueError, KeyError):
            pass
    kept, left_out, how, pairs = [], [], Counter(), Counter()
    for r in read(Path(args.data) / "records.jsonl"):
        answers = said.get(r["id"], {})
        right = sum(a == r["status"] for a in answers.values())
        how[f"{right} of {len(answers)} answers agree"] += 1
        if answers and right == 0:
            left_out.append({**r, "second_opinion": answers})
            pairs[(r["status"], answers.get("n", answers.get("r")))] += 1
        else:
            kept.append(r)
    random.Random(args.seed).shuffle(kept)
    valid = kept[: args.valid]
    write(out / "valid.jsonl", valid)
    write(out / "train.jsonl", kept[args.valid :])
    write(out / "disagree.jsonl", left_out)
    print(dict(how))
    print(f"{len(kept) - len(valid)} for training, {len(valid)} to watch the training, {len(left_out)} left out")
    for (written, read_as), n in pairs.most_common(15):
        print(f"  {n:4d}  written as {written}, read as {read_as}")


def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    commands = parser.add_subparsers(required=True)
    for name, run in (("ask", ask), ("compare", compare)):
        p = commands.add_parser(name)
        p.add_argument("--data", required=True, help="folder with records.jsonl")
        p.add_argument("--out", required=True)
        p.add_argument("--setaright", default="target/release/setaright")
        p.add_argument("--valid", type=int, default=200)
        p.add_argument("--seed", type=int, default=1)
        p.set_defaults(run=run)
    args = parser.parse_args()
    args.run(args)


if __name__ == "__main__":
    main()
