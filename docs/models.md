# The reply helper: rules, model, and what the numbers mean

## How a reply gets a label

1. **Rules first.** They decide only when exactly one status has a clear phrase, nothing in the same sentence negates it, nothing contradicts it and no higher-ranked status is even hinted at (German and English phrases).
2. **Optional local model.** For what the rules leave open, a small model that runs on your computer chooses one of eleven fixed labels and quotes the sentence that backs it. If the quote does not appear word for word in the visible e-mail text, the answer is dropped.
3. **Suggestions only for closing labels.** `answered` and `deleted` stop reminders, so a wrong one is the costly mistake. The model may only suggest them; only you can accept.

The eleven labels, the prompt and the JSON schema are in `crates/setaright-reply/`. Deadlines never involve the model.

## The model

Gemma 4 (Google DeepMind), Apache-2.0, E2B (about 3.3 GB, default) or E4B (about 5.2 GB), 4-bit files, served by llama.cpp (MIT) bound to `127.0.0.1` with `--offline` and a random key per run. Downloaded on your click, from a pinned revision, checked by size and sha256.

## Measured results (made-up e-mails only)

| Set (rules on, as in the app) | Stock E2B | Stock E4B | Trained E2B (trial) |
| --- | --- | --- | --- |
| 90 test e-mails (de/en): correct | 68 | 69 | 71 |
| 90 test e-mails: wrong | 2 | 2 | 0 |
| 162 held-out e-mails, 12 languages: correct | 117 | 127 | 125 |
| 162 held-out e-mails: wrong | 7 | 1 | 2 |

Every other e-mail stays `unclear` for you. The shipping bar for a trained model: **never more wrong labels than the stock model, on every set and language.** The trial model meets it, but it is **not shipped**: all tests are made-up e-mails, no native speaker has read them, and a second run showed a model that sometimes does not finish its answer.

**No accuracy figure is claimed for real mail.** Real company replies are needed, with personal data removed and labelled independently by two people. That is the most valuable contribution you can make: see [CONTRIBUTING.md](../CONTRIBUTING.md). More detail in [RESULTS.md](../RESULTS.md).

## Training your own

`tools/finetune/` has everything: a recipe for made-up e-mails (`spec.yaml`), the request writer, the label check through the real engine, LoRA training with MLX on a Mac, merge and conversion to GGUF, and the comparison that decides if a model meets the bar (see its README). The made-up training e-mails and the trained weights are not in the repository; the scripts regenerate them. The data was written by a hosted AI writing service; check that service's terms before you publish a dataset made with it.
