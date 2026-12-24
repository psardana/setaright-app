# SPDX-License-Identifier: GPL-3.0-or-later
"""Builds a render harness for the app's screens from a JSON dump.

Usage: python3 make_harness.py DUMP.json OUT_DIR
Then: swift snap.swift "file://OUT_DIR/index.html#letter:4" out.png 1300

DUMP.json comes from the ignored test `dump_screens_for_rendering` in
crates/setaright-app/src/commands.rs (env SETARIGHT_DUMP_FROM=data folder,
SETARIGHT_DUMP_TO=json, optional SETARIGHT_DUMP_PICK="draft:id,id").
Routes: #letter:N #reply:N #request:N #new:TEXT #setup:N #companies #details #settings
"""
import json, os, shutil, sys
here = os.path.dirname(os.path.abspath(__file__))
dump, out = sys.argv[1], sys.argv[2]
ui = os.path.join(here, "..", "..", "crates", "setaright-app", "ui")
os.makedirs(out, exist_ok=True)
for f in ("app.js", "app.css"):
    shutil.copy(os.path.join(ui, f), out)
shutil.copy(os.path.join(here, "index.html"), out)
data = json.load(open(dump))
head = "// Stand-in for the window's bridge: answers with what the app's own\n// functions returned for demo data. Changes are accepted and ignored.\n"
tail = open(os.path.join(here, "mock_tail.js")).read()
open(os.path.join(out, "mock.js"), "w").write(head + "window.__DATA = " + json.dumps(data, ensure_ascii=False, indent=1) + ";\n" + tail)
