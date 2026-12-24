# Fine-tuning tools

These scripts train a version of the local reply model on Setaright's own task. The plan and the results are in `docs/fine-tune-plan.md`. The data itself (made-up e-mails, trained models) is private and stays in the git-ignored folder `data-finetune/`.

The order of work, with `$D` for a folder inside `data-finetune/`:

| Step | Command | What it does |
|---|---|---|
| 1 | `setaright dataset prompt > definitions.txt` | Writes out the app's own label definitions |
| 2 | `generate.py plan --spec spec.yaml --count 5000 --seed 2 --definitions definitions.txt --out $D` | Draws a label, language, situation and style for each e-mail, and writes the writing requests (`requests.jsonl`, five e-mails each) |
| 3 | any large model | Answers each request; the answers go to `$D/answers.jsonl` as `{"id", "text"}` |
| 4 | `generate.py build --out $D` | Turns the answers into real e-mail files with headers, HTML or quoted text |
| 5 | `setaright dataset check $D --against testset --against HELD_OUT` | Runs each e-mail through the real engine and drops what does not hold up |
| 6 | `setaright dataset export $D` | Writes each kept e-mail exactly as the model sees it in the app |
| 7 | `labelcheck.py ask`, then `compare` | A second model labels every e-mail blind; unclear cases are left out, the rest is split for training |
| 8 | `train.py train --model WEIGHTS --data CHECK --out RUN` | Trains small extra matrices (LoRA) with MLX on the Mac |
| 9 | `train.py merge --model WEIGHTS --adapter RUN --out MERGED` | Adds them to the original weights |
| 10 | `convert_hf_to_gguf.py`, then `llama-quantize` (llama.cpp b12110) | Makes the file the app loads |
| 11 | `setaright eval`, then `compare.py BASE.json NEW.json` | Measures it and checks the bar for shipping |

The held-out set is made with `holdout-spec.yaml` and a different writing model, through steps 2 to 4, then `dataset check --for-test` and `dataset test-set`. Nothing is tuned on it.

`generate.py` needs PyYAML, `train.py` needs `mlx-lm`. `labelcheck.py` and `compare.py` need only Python.

`train.py` works with Gemma 4 models whose upper layers share the lower layers' keys and values. It uses that to skip work that cannot change the answer, and compares itself with the plain model at every start.
