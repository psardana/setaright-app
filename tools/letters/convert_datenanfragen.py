#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
"""Turns Datenanfragen.de's letter templates (CC0-1.0,
github.com/datenanfragen/data, folder templates/) into Setaright's built-in
letters for the languages where all three exist: access, erasure, reminder.

    python3 -I tools/letters/convert_datenanfragen.py DOWNLOADED/templates COMMIT

The conversion is mechanical; the legal wording is theirs, word for word,
apart from plain spelling mistakes (see SPELLING)
and one article number (see FIXUPS):
- optional parts Setaright does not offer are left out: the list of other
  services (`[runs>…]`), data portability, the partial-erasure variant and
  the added objection;
- the identification part (`[has_fields>…]`) is kept, with Setaright's
  name, address and picked details in place of `{id_data}`;
- the reminder's free-text slot is filled with the example sentence the
  template itself gives (no reply within the month of Art. 12(3));
- italics markup is dropped;
- Setaright's subject line, "To:" and "Date:" lines and the signature
  (the person's name) are added; they are the only new words.
"""
import re
import sys
from pathlib import Path

OUT = Path(__file__).resolve().parents[2] / "crates/setaright-core/templates"

# Per language: name, "To", "Date", subjects (access, erasure, reminder).
LANGUAGES = {
    "cs": ("Czech", "Komu", "Datum", "Žádost o přístup podle čl. 15 GDPR", "Žádost o výmaz podle čl. 17 GDPR", "Upomínka: moje žádost ze dne {{request_date}}"),
    "el": ("Greek", "Προς", "Ημερομηνία", "Αίτημα πρόσβασης σύμφωνα με το άρθρο 15 ΓΚΠΔ", "Αίτημα διαγραφής σύμφωνα με το άρθρο 17 ΓΚΠΔ", "Υπενθύμιση: το αίτημά μου της {{request_date}}"),
    "es": ("Spanish", "Para", "Fecha", "Solicitud de acceso según el artículo 15 del RGPD", "Solicitud de supresión según el artículo 17 del RGPD", "Recordatorio: mi solicitud del {{request_date}}"),
    "fr": ("French", "À", "Date", "Demande d'accès en vertu de l'article 15 du RGPD", "Demande d'effacement en vertu de l'article 17 du RGPD", "Rappel : ma demande du {{request_date}}"),
    "hr": ("Croatian", "Za", "Datum", "Zahtjev za pristup prema članku 15. Opće uredbe o zaštiti podataka", "Zahtjev za brisanje prema članku 17. Opće uredbe o zaštiti podataka", "Podsjetnik: moj zahtjev od {{request_date}}"),
    "it": ("Italian", "A", "Data", "Richiesta di accesso ai sensi dell'articolo 15 del GDPR", "Richiesta di cancellazione ai sensi dell'articolo 17 del GDPR", "Sollecito: la mia richiesta del {{request_date}}"),
    "nl": ("Dutch", "Aan", "Datum", "Verzoek om inzage op grond van artikel 15 AVG", "Verzoek om wissing op grond van artikel 17 AVG", "Herinnering: mijn verzoek van {{request_date}}"),
    "pt": ("Portuguese", "Para", "Data", "Pedido de acesso nos termos do artigo 15.º do RGPD", "Pedido de apagamento nos termos do artigo 17.º do RGPD", "Lembrete: o meu pedido de {{request_date}}"),
    # Datenanfragen.de has only one of the three here (ro: access, sv:
    # reminder); the others are machine-translated (see the README).
    "ro": ("Romanian", "Către", "Data", "Cerere de acces conform articolului 15 din RGPD", "Cerere de ștergere conform articolului 17 din RGPD", "Reamintire: cererea mea din {{request_date}}"),
    "sv": ("Swedish", "Till", "Datum", "Begäran om tillgång enligt artikel 15 i GDPR", "Begäran om radering enligt artikel 17 i GDPR", "Påminnelse: min begäran av den {{request_date}}"),
}

KINDS = [
    ("access", "access-default.txt", "access request", "{{company}} {{today}} {{name}} {{address}} {{details}}"),
    ("erasure", "erasure-default.txt", "erasure request", "{{company}} {{today}} {{name}} {{address}} {{details}}"),
    ("reminder", "admonition.txt", "reminder after the due date", "{{company}} {{today}} {{name}} {{address}} {{request_date}} {{due_date}} {{request_article}}"),
]

DROP = {"runs", "data_portability", "erase_some", "include_objection"}
KEEP = {"has_fields", "erase_all"}


def blocks(text):
    """Resolves `[tag>…]` parts: dropped or kept without the brackets."""
    out, i = [], 0
    while True:
        m = re.compile(r"\[([a-z_]+)>").search(text, i)
        if not m:
            out.append(text[i:])
            return "".join(out)
        end = text.find("]", m.end())
        if end < 0:
            raise SystemExit(f"unclosed [{m.group(1)}>")
        tag, inner = m.group(1), text[m.end():end]
        if "[" in inner:
            raise SystemExit(f"nested part in [{tag}>")
        out.append(text[i:m.start()])
        if tag in KEEP:
            out.append(inner)
        elif tag not in DROP:
            raise SystemExit(f"unknown part [{tag}>")
        i = end + 1


def convert(kind, text):
    text = text.replace("\r\n", "\n").strip("\n")
    text = re.sub(r"</?italic>", "", text)
    text = blocks(text)
    if kind == "reminder":
        # The free-text slot: the example the template gives, after its first colon.
        def example(m):
            inner = m.group(1)
            if ":" not in inner:
                raise SystemExit("reminder slot without an example")
            return inner.split(":", 1)[1].strip()
        text = re.sub(r"\{([^{}]{20,})\}", example, text)
    text = text.replace("{id_data}", "{{name}}\n{{address}}\n{{details}}\n")
    text = text.replace("{request_date}", "{{request_date}}").replace("{request_article}", "{{request_article}}")
    text = text.replace("{Artikel}", "{{request_article}}")  # the church reminders name a paragraph
    left = re.findall(r"(?<!\{)\{[a-z_]+\}(?!\})", text)
    if left:
        raise SystemExit(f"{kind}: fields left: {left}")
    # A colon that led into the removed list of services, with the full stop
    # left on the next line (Spanish): one full stop.
    text = re.sub(r":[ \t]*\n[ \t]*\.", ".", text)
    # Spaces left in front of a full stop or comma where a part was removed.
    text = re.sub(r"[ \t]+([.,])", r"\1", text)
    text = re.sub(r"[ \t]{2,}", " ", text)
    text = re.sub(r"\n{3,}", "\n\n", text)
    return text.strip("\n")


# Where leaving out the list of services leaves a sentence broken, and
# one corrected article number.
FIXUPS = [
    ("fr", "erasure", "explicitement, ainsi que tous", "explicitement tous"),
    # One wrong article: personal data is defined in Article 4(1), not 14(1).
    ("es", "erasure", "artículo 14(1)", "artículo 4(1)"),
]


# Plain spelling mistakes in the source files: wrong letters, accents, endings
# and punctuation, missing or doubled small words, invisible characters. Nothing
# here changes what a letter asks for or which article it names; such points
# wait for a lawyer (docs/translation-review-2.md). Per language: (text, replacement).
SPELLING = {
    "cs": [
        ("\u00ad", ""),
        ("osobních údajů týkající se", "osobních údajů týkajících se"),
        ("této námitky, prosím", "této námitky prosím"),
        ("nedojde vyhrazuji", "nedojde, vyhrazuji"),
    ],
    "el": [
        (";\n", "·\n"),  # the Latin semicolon is the Greek question mark
        ("να ασκήθώ δικαστικά", "να κινηθώ δικαστικά"),
        ("να ασκήθω δικαστικά", "να κινηθώ δικαστικά"),
        ("να ασκηθώ δικαστικά", "να κινηθώ δικαστικά"),
        ("υποβάλλω καταγγελία", "υποβάλω καταγγελία"),
        ("επηρρεαζόμενα", "επηρεαζόμενα"),
        ("}} Σας έστειλα", "}} σας έστειλα"),
        ("\n Διαγράψτε", "\nΔιαγράψτε"),
    ],
    "es": [
        ("podeís", "podéis"),
        ("Si háis hecho", "Si habéis hecho"),
        ("estaís obligado de", "estáis obligados de"),
        ("repuesta", "respuesta"),
        ("responded por favor mi petición", "responded por favor a mi petición"),
    ],
    "fr": [
        ("par la présente, demander", "par la présente demander"),
        ("comme définit par", "comme défini par"),
        ("mentionné l'Article", "mentionné à l'Article"),
        ("dans tout les cas", "dans tous les cas"),
    ],
    "hr": [
        ("članku 4. stavke 1. i 2.", "članku 4. stavcima 1. i 2."),
        ("članku 4. stavka", "članku 4. stavku"),
        ("članku 12. stavka", "članku 12. stavku"),
        ("članku 17. stavka", "članku 17. stavku"),
        ("člankom 17. stavka", "člankom 17. stavkom"),
        ("gdjegod", "gdje god"),
    ],
    "nl": [
        ("toestemmming", "toestemming"),
        ("kopieën or replicaties", "kopieën of replicaties"),
        ("Ik het de volgende", "Ik heb de volgende"),
        ("heb ik dusver", "heb ik tot dusver"),
        ("Dankuwel", "Dank u wel"),
        ("Vriendlijk", "Vriendelijk"),
        ("tenminste", "ten minste"),
    ],
    "pt": [
        ("\u200b", ""),
        ("éstá", "está"),
        ("contrário,reservo", "contrário, reservo"),
        ("adequadamente a minha", "adequadamente à minha"),
    ],
    "ro": [
        ("RGDP", "RGPD"),
        ("soluționați cerea ", "soluționați cererea "),
        ("accesul următoarelor informații", "accesul la următoarele informații"),
        ("nici un fel", "niciun fel"),
    ],
}


def mend(code, body):
    """The text with the plain spelling mistakes mended, and the words for its header."""
    mended = body
    for old, new in SPELLING.get(code, []):
        mended = mended.replace(old, new)
    return mended, ", plain spelling mistakes mended" if mended != body else ""


def main(src, commit):
    src = Path(src)
    if not src.is_dir():
        raise SystemExit(f"no such folder: {src}")
    for code, (name, to, date, *subjects) in LANGUAGES.items():
        for (kind, file, describe, placeholders), subject in zip(KINDS, subjects):
            if not (src / code / file).is_file():
                print(f"{kind}.{code}.txt: no Datenanfragen.de template; left as it is")
                continue
            body = convert(kind, (src / code / file).read_text(encoding="utf-8"))
            for lang, k, old, new in FIXUPS:
                if (lang, k) == (code, kind):
                    if old not in body:
                        raise SystemExit(f"fix-up for {code} {kind} no longer applies")
                    body = body.replace(old, new)
            body, note = mend(code, body)
            colon = " : " if code == "fr" else ": "  # French puts a space before the colon
            out = (
                f"# Setaright template: {describe}, {name}. Fixed wording.\n"
                f"# Placeholders: {placeholders}\n"
                f"# Wording from the Datenanfragen.de template {code}/{file} (CC0-1.0, commit {commit[:7]}),\n"
                f"# converted by tools/letters/convert_datenanfragen.py{note}. Not yet reviewed by a lawyer.\n"
                f"Subject: {subject}\n\n{to}{colon}{{{{company}}}}\n{date}{colon}{{{{today}}}}\n\n{body}\n{{{{name}}}}\n"
            )
            (OUT / f"{kind}.{code}.txt").write_text(out, encoding="utf-8")
            print(f"{kind}.{code}.txt")


# Special texts (backlog D8): records of the directory name them in
# `custom-access-template` / `custom-erasure-template`. (name, kind, file,
# languages, subjects per language).
GENERAL_ACCESS = {"de": "Auskunft nach Art. 15 DSGVO", "en": "Subject access request under Article 15 GDPR"}
GENERAL_ACCESS.update({c: v[3] for c, v in LANGUAGES.items()})
REMINDER = {"de": "Erinnerung an meinen Antrag vom {{request_date}}"}
LABELS = {"de": ("An", "Datum"), "en": ("To", "Date")}
LABELS.update({c: (v[1], v[2]) for c, v in LANGUAGES.items()})
NAMES = {"de": "German", "en": "English"}
NAMES.update({c: v[0] for c, v in LANGUAGES.items()})
SPECIALS = [
    ("tracking", "access", "access-tracking.txt", GENERAL_ACCESS),
    ("evangelische-kirche", "access", "access-evangelische-kirche.txt", {"de": "Auskunft nach § 19 DSG-EKD"}),
    ("evangelische-kirche", "erasure", "erasure-evangelische-kirche.txt", {"de": "Löschung meiner Daten nach § 23 DSG-EKD"}),
    ("evangelische-kirche", "reminder", "admonition-evangelische-kirche.txt", REMINDER),
    ("katholische-kirche", "access", "access-katholische-kirche.txt", {"de": "Auskunft nach § 17 KDG"}),
    ("katholische-kirche", "erasure", "erasure-katholische-kirche.txt", {"de": "Löschung meiner Daten nach § 21 KDG"}),
    ("katholische-kirche", "reminder", "admonition-katholische-kirche.txt", REMINDER),
    ("bundesjustizamt", "access", "access-bundesjustizamt.txt", {"de": GENERAL_ACCESS["de"]}),
    ("bundespolizei", "access", "access-bundespolizei.txt", {"de": GENERAL_ACCESS["de"]}),
    ("lka-nds", "access", "access-lka-nds.txt", {"de": GENERAL_ACCESS["de"]}),
    ("drk-brandenburg-datenleck", "access", "access-drk-brandenburg-datenleck.txt", {"de": GENERAL_ACCESS["de"]}),
]
# Mistakes in the source files, mended before converting (and worth
# reporting to Datenanfragen.de): (language, file, text, replacement).
SOURCE_FIXES = [
    # The objection part is never closed, so it would swallow the rest.
    ("de", "erasure-katholische-kirche.txt", "überwiegen.\n\nIch bin der Meinung", "überwiegen.]\n\nIch bin der Meinung"),
]
SPECIAL_DIR = OUT / "special"
TABLE = OUT.parent / "src/special_texts.rs"


def specials(src, commit):
    SPECIAL_DIR.mkdir(exist_ok=True)
    rows = []
    for name, kind, file, subjects in SPECIALS:
        placeholders = dict((k, p) for k, _, _, p in KINDS)[kind]
        for code, subject in sorted(subjects.items()):
            path = src / code / file
            if not path.is_file():
                continue
            raw = path.read_text(encoding="utf-8")
            for lang, fixed_file, old, new in SOURCE_FIXES:
                if (lang, fixed_file) == (code, file):
                    if old not in raw:
                        raise SystemExit(f"source fix for {code}/{file} no longer applies")
                    raw = raw.replace(old, new)
            body, note = mend(code, convert(kind, raw))
            to, date = LABELS[code]
            colon = " : " if code == "fr" else ": "
            out = (
                f"# Setaright special text \"{name}\": {kind}, {NAMES[code]}. Fixed wording.\n"
                f"# Placeholders: {placeholders}\n"
                f"# Wording from the Datenanfragen.de template {code}/{file} (CC0-1.0, commit {commit[:7]}),\n"
                f"# converted by tools/letters/convert_datenanfragen.py{note}. Not yet reviewed by a lawyer.\n"
                f"Subject: {subject}\n\n{to}{colon}{{{{company}}}}\n{date}{colon}{{{{today}}}}\n\n{body}\n{{{{name}}}}\n"
            )
            target = SPECIAL_DIR / f"{name}.{kind}.{code}.txt"
            target.write_text(out, encoding="utf-8")
            rows.append(f'    ("{name}", "{kind}", "{code}", include_str!("../templates/special/{target.name}")),')
            print(f"special/{target.name}")
    TABLE.write_text(
        "//! Special texts named by directory records (backlog D8), generated by\n"
        "//! `tools/letters/convert_datenanfragen.py`: (name, letter, language, text).\n\n"
        "pub const SPECIAL: &[(&str, &str, &str, &str)] = &[\n" + "\n".join(rows) + "\n];\n",
        encoding="utf-8",
    )


if __name__ == "__main__":
    main(*sys.argv[1:3])
    specials(Path(sys.argv[1]), sys.argv[2])
