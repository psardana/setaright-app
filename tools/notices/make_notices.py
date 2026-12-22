#!/usr/bin/env python3
"""Writes the third-party notices Setaright ships: every package the app and
the command line are built from (all platforms), its licence, and the
licence texts the package itself carries (also those of bundled C code such
as SQLCipher, libtomcrypt and OpenSSL), plus the data Setaright ships or
fetches. Identical texts are printed once.

    python3 -I tools/notices/make_notices.py           # writes the file
    python3 -I tools/notices/make_notices.py --check   # fails if it is out of date

Needs cargo (offline: only the local package cache is read). Refuses when
a package is under GPL, AGPL or LGPL without a permissive alternative.
"""
import hashlib
import json
import os
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
OUT = ROOT / "crates/setaright-core/notices/THIRD-PARTY-NOTICES.txt"
ROOTS = ("setaright-app", "setaright")
LICENCE_FILE = re.compile(r"^(LICEN[CS]E|COPYING|NOTICE|UNLICENSE|COPYRIGHT)", re.I)
PERMISSIVE = ("MIT", "Apache-2.0", "BSD-2-Clause", "BSD-3-Clause", "ISC", "Zlib", "Unlicense", "0BSD", "CC0-1.0", "Unicode-3.0")

DATA = """\
DATA

Thunderbird ISPDB (mail server settings), MPL-2.0. Shipped unchanged in
  third_party/ispdb. Source: https://github.com/thunderbird/autoconfig
  The MPL-2.0 text: https://mozilla.org/MPL/2.0/
Datenanfragen.de company directory, CC0-1.0. Downloaded by the person on a
  click from https://www.datenanfragen.de/offline-data.json
Datenanfragen.de letter templates, CC0-1.0. Access, erasure and reminder
  letters in Czech, Greek, Spanish, French, Croatian, Italian, Dutch and
  Portuguese, converted from https://github.com/datenanfragen/data
  (folder templates/, commit b483762).
CNIL, "Organismes ayant designe un(e) delegue(e) a la protection des
  donnees", Licence Ouverte 2.0 (Etalab). Downloaded by the person on a
  click from data.gouv.fr; source and date are shown with every record.
My Data Done Right organisation database (Bits of Freedom), CC0-1.0.
  Downloaded by the person on a click from https://www.mydatadoneright.eu
Gemma 4 models (Google DeepMind), Apache-2.0. Downloaded by the person on
  a click from Hugging Face; not part of Setaright.

PROGRAM SHIPPED WITH THE APP

llama.cpp (ggml-org), llama-server build b12110 (version 0.9.0) with the
  libraries it loads, MIT. Packed into the app's "llama" folder, together
  with its licence file; it runs the local AI. Source:
  https://github.com/ggml-org/llama.cpp (release b12110). Licence text:
  under "llama.cpp" below.

FONT BUILT INTO THE PROGRAM

DejaVu Sans 2.37 (regular and bold), from the dejavu package. Used for the
  PDF of a letter on paper. Bitstream Vera and Arev licences; DejaVu's own
  changes are in the public domain. Licence text: under "DejaVu fonts"
  below.
"""


def metadata():
    out = subprocess.run(
        ["cargo", "metadata", "--offline", "--format-version", "1"],
        cwd=ROOT, check=True, capture_output=True, text=True,
    ).stdout
    return json.loads(out)


def shipped(meta):
    """Packages reached from the app and the command line by normal
    dependencies (not test or build-only ones, except bundled C sources),
    on any platform."""
    packages = {p["id"]: p for p in meta["packages"]}
    nodes = {n["id"]: n for n in meta["resolve"]["nodes"]}
    todo = [p["id"] for p in meta["packages"] if p["name"] in ROOTS]
    seen = set()
    while todo:
        pid = todo.pop()
        if pid in seen:
            continue
        seen.add(pid)
        for dep in nodes[pid]["deps"]:
            kinds = [k["kind"] for k in dep["dep_kinds"]]
            # Normal dependencies; and build-time packages whose C source is
            # compiled into the program (`openssl-src`, `sqlcipher-src`).
            if None in kinds or ("build" in kinds and packages[dep["pkg"]]["name"].endswith("-src")):
                todo.append(dep["pkg"])
    own = {p["id"] for p in meta["packages"] if p["source"] is None}
    return sorted((packages[i] for i in seen if i not in own), key=lambda p: (p["name"], p["version"]))


def copyleft_only(expression):
    """True if the licence has a GPL-family term and no permissive choice."""
    if not re.search(r"GPL", expression):
        return False
    choices = re.split(r"\s+OR\s+|/", expression.replace("(", " ").replace(")", " "))
    return not any(any(p in c for p in PERMISSIVE) and "GPL" not in c for c in choices)


def licence_files(package):
    """Licence texts the package carries: at its top and one folder down
    (bundled C code keeps them there)."""
    top = Path(package["manifest_path"]).parent
    found = []
    for path in sorted(top.iterdir()):
        if path.is_file() and LICENCE_FILE.match(path.name):
            found.append(path)
        elif path.is_dir() and path.name not in ("tests", "test", "examples", "benches", "target"):
            for inner in sorted(path.iterdir()):
                if inner.is_file() and LICENCE_FILE.match(inner.name):
                    found.append(inner)
    return found


def standard_text(expression, authors, texts_by_name):
    """For a package without a licence file: the standard text of its
    licence(s), taken from other packages, with its authors for MIT."""
    out = []
    for name, sample in texts_by_name.items():
        if name in expression and sample:
            text = sample
            if name == "MIT":
                body = sample.split("\n\n", 1)[1] if "\n\n" in sample else sample
                holders = ", ".join(authors) if authors else "the authors of this package"
                text = f"Copyright (c) {holders}\n\n{body}"
            out.append((f"{name} (standard text)", text))
    return out


def build():
    meta = metadata()
    packages = shipped(meta)
    bad = [f"{p['name']} {p['version']}: {p.get('license')}" for p in packages if copyleft_only(p.get("license") or "")]
    if bad:
        raise SystemExit("copyleft-only packages, not allowed in a closed product:\n" + "\n".join(bad))
    # Samples of the standard texts, from packages that ship them.
    samples = {"Apache-2.0": None, "MIT": None}
    for p in packages:
        for f in licence_files(p):
            text = f.read_text(encoding="utf-8", errors="replace")
            if samples["Apache-2.0"] is None and "Apache License" in text and "Version 2.0, January 2004" in text and "END OF TERMS" in text:
                samples["Apache-2.0"] = text.strip()
            if samples["MIT"] is None and text.lstrip().startswith("Copyright") and "Permission is hereby granted, free of charge" in text:
                samples["MIT"] = text.strip()
    texts = {}  # hash -> (text, [package labels])
    listing = []
    for p in packages:
        label = f"{p['name']} {p['version']}"
        expression = p.get("license") or "see licence file"
        listing.append(f"{label}  —  {expression}" + (f"  —  {p['repository']}" if p.get("repository") else ""))
        files = [(f.name, f.read_text(encoding="utf-8", errors="replace").strip()) for f in licence_files(p)]
        if not files:
            files = standard_text(expression, p.get("authors") or [], samples)
        for name, text in files:
            if not text:
                continue
            key = hashlib.sha256(text.encode()).hexdigest()
            texts.setdefault(key, (text, []))[1].append(f"{label} ({name})")
    out = [
        "THIRD-PARTY NOTICES FOR SETARIGHT",
        "",
        "Setaright is built with the open-source software listed below and",
        "uses the data listed below. Each part is under its own licence; the",
        "texts follow. This file is generated by tools/notices/make_notices.py.",
        "",
        DATA,
        f"SOFTWARE ({len(packages)} packages, all platforms)",
        "",
        *listing,
        "",
        "LICENCE TEXTS",
    ]
    for text, users in sorted(texts.values(), key=lambda t: t[1][0]):
        out += ["", "=" * 72, "Used by: " + ", ".join(users), "-" * 72, text]
    llama = (Path(__file__).parent / "llama.cpp-LICENSE.txt").read_text(encoding="utf-8").strip()
    out += ["", "=" * 72, "Used by: llama.cpp (llama-server, packed into the app)", "-" * 72, llama]
    dejavu = [p for p in packages if p["name"] == "dejavu"]
    if dejavu:
        folder = Path(dejavu[0]["manifest_path"]).parent / "assets"
        fonts = sorted(folder.glob("dejavu-fonts-ttf-*/LICENSE"))
        if not fonts:
            raise SystemExit("the dejavu package carries no font licence file")
        out += ["", "=" * 72, "Used by: DejaVu fonts (built into the PDF letters)", "-" * 72, fonts[0].read_text(encoding="utf-8", errors="replace").strip()]
    return "\n".join(out) + "\n", len(packages), len(texts)


def main():
    text, count, distinct = build()
    if "--check" in sys.argv:
        if not OUT.is_file() or OUT.read_text(encoding="utf-8") != text:
            raise SystemExit(f"{OUT.relative_to(ROOT)} is out of date: run tools/notices/make_notices.py")
        print(f"up to date: {count} packages")
        return
    OUT.parent.mkdir(parents=True, exist_ok=True)
    OUT.write_text(text, encoding="utf-8")
    print(f"{OUT.relative_to(ROOT)}: {count} packages, {distinct} distinct licence texts, {len(text.encode())} bytes")


if __name__ == "__main__":
    main()
