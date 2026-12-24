#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
"""Compare two or more `setaright eval` result files that used the same test set.

  compare.py BASE.json NEW.json [MORE.json ...]

The bar for shipping a trained model is the column "wrong": never more wrong
labels than the first file, on any set and in any language.
"""

import json
import sys
from collections import Counter


def load(path):
    data = json.load(open(path))
    return data["name"], {r["id"]: r for r in data["records"]}


def wrong(r):
    """A label other than `unclear` that is not the expected one."""
    return not r["correct"] and r["got"] != "unclear"


def row(name, rows):
    n = len(rows)
    raw = sum(r["model_raw_status"] == r["expected"] for r in rows if r["model_raw_status"])
    asked = sum(bool(r["model_raw_status"]) for r in rows)
    suggested = [r for r in rows if r["suggested"]]
    good = sum(r["suggested"] == r["expected"] for r in suggested)
    return (f"| {name} | {sum(r['correct'] for r in rows)} of {n} | {sum(map(wrong, rows))} | {good} | "
            f"{len(suggested) - good} | {raw} of {asked} | {sum(bool(r['model_error']) for r in rows)} | "
            f"{sum(r['seconds'] for r in rows) / n:.2f} |")


def main():
    runs = [load(p) for p in sys.argv[1:]]
    base_name, base = runs[0]
    if any(set(records) != set(base) for _, records in runs):
        raise SystemExit("the files do not cover the same e-mails")
    print("| Run | Correct | Wrong | Suggestions right | Suggestions wrong | Model's own answer right | Model errors | Seconds |")
    print("|---|---|---|---|---|---|---|---|")
    for name, records in runs:
        print(row(name, list(records.values())))
    languages = sorted({r["lang"] for r in base.values()})
    print("\nCorrect / wrong per language\n")
    print("| Run | " + " | ".join(languages) + " |\n|" + "---|" * (len(languages) + 1))
    for name, records in runs:
        cells = []
        for lang in languages:
            rows = [r for r in records.values() if r["lang"] == lang]
            cells.append(f"{sum(r['correct'] for r in rows)}/{sum(map(wrong, rows))}")
        print(f"| {name} | " + " | ".join(cells) + " |")
    for name, records in runs[1:]:
        better = [i for i in base if records[i]["correct"] and not base[i]["correct"]]
        worse = [i for i in base if base[i]["correct"] and not records[i]["correct"]]
        print(f"\n{name} against {base_name}: {len(better)} e-mails newly right, {len(worse)} newly not right")
        for i in sorted(i for i in base if wrong(records[i])):
            r = records[i]
            mark = "also wrong before" if wrong(base[i]) else "NEW"
            print(f"  wrong: {i} {r['lang']} expected {r['expected']}, got {r['got']}, by {r['decided_by']} ({mark})")
        more = [lang for lang in languages if sum(wrong(r) for r in records.values() if r["lang"] == lang)
                > sum(wrong(r) for r in base.values() if r["lang"] == lang)]
        total = sum(map(wrong, records.values())), sum(map(wrong, base.values()))
        print(f"  bar for shipping: {'MET' if total[0] <= total[1] and not more else 'NOT met'}"
              f" (wrong {total[1]} -> {total[0]}; languages with more wrong: {', '.join(more) or 'none'})")
        print(f"  wrong by kind: {dict(Counter(r['decided_by'] for r in records.values() if wrong(r)))}")


if __name__ == "__main__":
    main()
