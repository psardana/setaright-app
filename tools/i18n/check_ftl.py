#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
"""Checks a translated Fluent file against en.ftl: the same message IDs in
the same order, the same variables ({ $name }) in each message, the same
literal placeholders ({"{{name}}"}), every selector with a default (*[...]),
only plural categories that the language has (CLDR), and the number itself
in forms that cover more than one number (21 in Croatian uses [one]).

    python3 -I tools/i18n/check_ftl.py crates/setaright-core/locales/fr.ftl
"""
import re
import sys
from pathlib import Path

CATEGORIES = {
    "bg": {"one", "other"}, "cs": {"one", "few", "many", "other"}, "da": {"one", "other"},
    "de": {"one", "other"}, "el": {"one", "other"}, "en": {"one", "other"},
    "es": {"one", "many", "other"}, "et": {"one", "other"}, "fi": {"one", "other"},
    "fr": {"one", "many", "other"}, "ga": {"one", "two", "few", "many", "other"},
    "hr": {"one", "few", "other"}, "hu": {"one", "other"}, "it": {"one", "many", "other"},
    "lt": {"one", "few", "many", "other"}, "lv": {"zero", "one", "other"},
    "mt": {"one", "two", "few", "many", "other"}, "nl": {"one", "other"},
    "pl": {"one", "few", "many", "other"}, "pt": {"one", "many", "other"},
    "ro": {"one", "few", "other"}, "sk": {"one", "few", "many", "other"},
    "sl": {"one", "two", "few", "other"}, "sv": {"one", "other"},
}

# Plural forms that stand for several numbers, so the text must show which.
SEVERAL = {"hr": {"one"}, "lt": {"one"}, "lv": {"zero", "one"}, "sl": {"one", "two"}}


def messages(text):
    """ID -> full text of the message (first line plus indented lines)."""
    out, current = {}, None
    for line in text.splitlines():
        if line.startswith("#") or not line.strip():
            current = None if not line.strip() else current
            continue
        m = re.match(r"^([a-z][a-z0-9_-]*) =(.*)$", line)
        if m:
            current = m.group(1)
            if current in out:
                raise SystemExit(f"message {current} appears twice")
            out[current] = m.group(2)
        elif current and (line.startswith((" ", "\t")) or line.strip() == "}"):
            out[current] += "\n" + line
        else:
            raise SystemExit(f"line not understood: {line!r}")
    return out


def main(path):
    path = Path(path)
    code = path.stem
    english = messages((path.parent / "en.ftl").read_text(encoding="utf-8"))
    here = messages(path.read_text(encoding="utf-8"))
    problems = []
    missing = [i for i in english if i not in here]
    extra = [i for i in here if i not in english]
    if missing:
        problems.append(f"missing: {missing}")
    if extra:
        problems.append(f"not in en.ftl: {extra}")
    if [i for i in here if i in english] != [i for i in english if i in here]:
        problems.append("the order differs from en.ftl")
    allowed = CATEGORIES.get(code, {"one", "other"})
    for mid, en_text in english.items():
        text = here.get(mid)
        if text is None:
            continue
        if not text.strip():
            problems.append(f"{mid}: empty")
        if set(re.findall(r"\$[a-z_]+", en_text)) - set(re.findall(r"\$[a-z_]+", text)):
            problems.append(f"{mid}: variables {sorted(set(re.findall(r'[$][a-z_]+', en_text)))} expected, found {sorted(set(re.findall(r'[$][a-z_]+', text)))}")
        if sorted(re.findall(r'\{"[^"]*"\}', en_text)) != sorted(re.findall(r'\{"[^"]*"\}', text)):
            problems.append(f"{mid}: the literal {{\"...\"}} parts differ from en.ftl")
        if "->" in text:
            if not re.search(r"^\s*\*\[", text, re.M):
                problems.append(f"{mid}: selector without a *[default]")
            for key in re.findall(r"^\s*\*?\[([a-z]+)\]", text, re.M):
                if key not in allowed:
                    problems.append(f"{mid}: [{key}] is not a plural category of {code} ({sorted(allowed)})")
            for key, variant in re.findall(r"^\s*\*?\[([a-z]+)\](.*)$", text, re.M):
                if key in SEVERAL.get(code, set()) and "$" not in variant:
                    problems.append(f"{mid}: [{key}] covers several numbers in {code}; show the number, not a word for it")
        bare = re.sub(r'\{"[^"]*"\}', "", text)
        if bare.count("{") != bare.count("}"):
            problems.append(f"{mid}: braces do not match")
    if problems:
        print(f"{path}: {len(problems)} problems")
        for p in problems:
            print("  " + p)
        return 1
    print(f"{path}: OK, {len(here)} messages")
    return 0


if __name__ == "__main__":
    sys.exit(max(main(p) for p in sys.argv[1:]))
