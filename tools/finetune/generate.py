# SPDX-License-Identifier: GPL-3.0-or-later
"""Plans synthetic replies from a spec file and turns the written texts into e-mails.

    python generate.py plan  --spec spec.yaml --count 50 --seed 1 --definitions labels.txt --out FOLDER
    python generate.py build --out FOLDER

`plan` draws what each e-mail has to be (label, language, situation, style)
and writes FOLDER/plan.jsonl and FOLDER/requests.jsonl. The requests go to the
writing model with a separate sender, which is not part of this repository and
leaves FOLDER/answers.jsonl. `build` joins both into FOLDER/examples.jsonl, the
input of `setaright dataset check`.

The label is drawn before anything is written; the writing model never picks
it. Nothing here reads testset/. Needs PyYAML.
"""

import argparse
import html
import json
import random
import re
import string
from collections import Counter
from email.message import EmailMessage
from email.utils import format_datetime
from datetime import datetime, timedelta, timezone
from pathlib import Path

import yaml

PER_REQUEST = 5
PRECEDENCE = ["undeliverable", "id_requested", "clarification_requested", "extension_claimed", "refused",
              "portal_requested", "answered", "deleted", "acknowledged", "auto_reply"]
LANGUAGES = {"de": "German", "en": "English", "cs": "Czech", "el": "Greek", "es": "Spanish", "fr": "French",
             "hr": "Croatian", "it": "Italian", "nl": "Dutch", "pt": "Portuguese", "ro": "Romanian", "sv": "Swedish"}

SYSTEM = """\
You write realistic e-mails for a test data set. Each one is what a person receives in their mailbox after they sent \
a company a data protection request (access to their data, or deletion, under the GDPR). A small program will later \
learn from them to recognise what such an e-mail says. Everything is made up.

The program uses these instructions. Read the status definitions and the order closely, because each e-mail has to fit its \
status and no status that ranks higher:

<definitions>
{definitions}
</definitions>

You get several numbered assignments. For each one write one e-mail and return:
- "n": the number of the assignment.
- "subject": the subject line, in the language of the e-mail.
- "body": the text of the e-mail, plain text with normal line breaks. No HTML, no Markdown, no quoted earlier message, \
no header lines.
- "evidence": the passage of the body that best shows the status, copied character by character. One sentence or part of \
a sentence, 12 to 250 characters, without a line break inside.

Rules:
- The status of the assignment must be what a careful reader would choose with the definitions above. If the \
assignment names a second status, both must really be in the e-mail.
- Never use the status names themselves, and never write about labels, assignments, programs or data sets.
- Write as a native writer of the language would in that country, in the style given. Only the style "non-native speaker" may sound off.
- The situation is a short note for you, not text to translate. Say it the way a real company would, in your own words.
- If the situation does not fit what the person had asked for, follow the situation and leave the other out.
- "evidence" must show the given status by itself. If the e-mail also carries a second status, never quote the sentence for that one.
- Use the given company name. People's names, addresses, amounts and dates are invented and fit the country. Use dates in 2025 to 2027. \
Web addresses end in .example. Some e-mails address the person by name, some do not.
- If a reference number is given, put exactly this number into the subject or the body, the way companies do. If none is \
given, do not give the case any reference, ticket or case number.
- Vary openings, sentence order and wording from one assignment to the next. Do not begin every e-mail with thanks, and do \
not repeat the wording of the assignment or of the definitions.
- Keep to the length given. A short e-mail may be a single sentence.
"""

SCHEMA = {
    "type": "object",
    "properties": {"emails": {"type": "array", "items": {
        "type": "object",
        "properties": {"n": {"type": "integer"}, "subject": {"type": "string"},
                       "body": {"type": "string"}, "evidence": {"type": "string"}},
        "required": ["n", "subject", "body", "evidence"], "additionalProperties": False}}},
    "required": ["emails"], "additionalProperties": False,
}

NAME_A = ["Nor", "Vel", "Kas", "Lum", "Tre", "Bor", "Sil", "Mar", "Fen", "Quo", "Ald", "Ister", "Pra", "Zel", "Ombra", "Hul"]
NAME_B = ["vanta", "dique", "mora", "tessa", "lindo", "rako", "wick", "dello", "brix", "nova", "sund", "pello", "garde", "trio"]

# The person's own request, as companies' mail programs quote it below the reply.
QUOTED = {
    "de": ("Am {d} schrieb {p}:", "hiermit bitte ich um Auskunft nach Art. 15 DSGVO bzw. Löschung meiner Daten.\nBitte bestätigen Sie mir das innerhalb eines Monats."),
    "en": ("On {d}, {p} wrote:", "I am writing to exercise my rights under the GDPR regarding the personal data you hold about me.\nPlease reply within one month."),
    "cs": ("Dne {d} napsal(a) {p}:", "tímto uplatňuji svá práva podle GDPR ohledně svých osobních údajů.\nProsím o odpověď do jednoho měsíce."),
    "el": ("Στις {d}, {p} έγραψε:", "με το παρόν ασκώ τα δικαιώματά μου βάσει του ΓΚΠΔ για τα προσωπικά μου δεδομένα.\nΠαρακαλώ απαντήστε εντός ενός μηνός."),
    "es": ("El {d}, {p} escribió:", "por la presente ejerzo mis derechos en virtud del RGPD sobre mis datos personales.\nLes ruego que respondan en el plazo de un mes."),
    "fr": ("Le {d}, {p} a écrit :", "par la présente, j'exerce mes droits au titre du RGPD concernant mes données personnelles.\nMerci de me répondre dans un délai d'un mois."),
    "hr": ("Dana {d} {p} je napisao/la:", "ovim putem ostvarujem svoja prava prema GDPR-u u vezi s mojim osobnim podacima.\nMolim odgovor u roku od mjesec dana."),
    "it": ("Il {d} {p} ha scritto:", "con la presente esercito i miei diritti ai sensi del GDPR sui miei dati personali.\nVi prego di rispondere entro un mese."),
    "nl": ("Op {d} schreef {p}:", "hierbij oefen ik mijn rechten onder de AVG uit met betrekking tot mijn persoonsgegevens.\nGraag ontvang ik binnen een maand antwoord."),
    "pt": ("Em {d}, {p} escreveu:", "venho exercer os meus direitos ao abrigo do RGPD sobre os meus dados pessoais.\nAgradeço resposta no prazo de um mês."),
    "ro": ("Pe {d}, {p} a scris:", "prin prezenta îmi exercit drepturile conform GDPR privind datele mele personale.\nVă rog să răspundeți în termen de o lună."),
    "sv": ("Den {d} skrev {p}:", "härmed utövar jag mina rättigheter enligt GDPR gällande mina personuppgifter.\nVänligen svara inom en månad."),
}


def pick(rng, entries):
    return rng.choices(entries, [e.get("weight", 1) for e in entries])[0]


def pick_key(rng, weights):
    return rng.choices(list(weights), list(weights.values()))[0]


def ticket(rng):
    digits = lambda n: "".join(rng.choices(string.digits, k=n))
    letters = lambda n: "".join(rng.choices("ABCDEFGHJKLMNPRSTUVWXZ", k=n))
    return rng.choice([
        lambda: digits(6), lambda: digits(8), lambda: f"{letters(2)}-{digits(5)}", lambda: f"{letters(3)}-{digits(6)}",
        lambda: f"2026-{digits(4)}", lambda: f"CAS-{digits(5)}-{letters(1)}{digits(1)}{letters(2)}{digits(1)}",
        lambda: f"{letters(2)}{digits(7)}", lambda: f"{digits(3)}/{digits(4)}/26"])()


def check_spec(spec):
    for label, entry in spec["labels"].items():
        for s in entry["scenarios"]:
            for other in s.get("also", []):
                if PRECEDENCE.index(other) < PRECEDENCE.index(label) and not s.get("exception"):
                    raise SystemExit(f"{label}: '{s['text']}' also names {other}, which ranks higher")
            if (label == "id_requested") != ("id_kind" in s):
                raise SystemExit(f"{label}: '{s['text']}': id_kind belongs to id_requested only")


def plan(args):
    spec = yaml.safe_load(Path(args.spec).read_text())
    check_spec(spec)
    rng = random.Random(args.seed)
    if "per_language" in spec:
        langs = [lang for lang, n in spec["per_language"].items() for _ in range(n)]
    else:
        langs = [pick_key(rng, spec["languages"]) for _ in range(args.count)]
    weights = {name: entry["weight"] for name, entry in spec["labels"].items()}

    # Held-out sets go round the labels in a fixed order, so that each
    # language gets nearly all of them; training data is drawn freely.
    cycles = {}

    def next_label(lang):
        if "per_language" not in spec:
            return pick_key(rng, weights)
        if not cycles.get(lang):
            names = list(weights)
            rng.shuffle(names)
            cycles[lang] = names
        return cycles[lang].pop()

    used = Counter()
    items = []
    for i, lang in enumerate(langs):
        label = next_label(lang)
        if "per_language" in spec:  # go through the situations evenly
            scenarios = spec["labels"][label]["scenarios"]
            scenario = scenarios[used[label] % len(scenarios)]
            used[label] += 1
        else:
            scenario = rng.choice(spec["labels"][label]["scenarios"])
        items.append({
            "id": f"{spec['name']}-{args.seed}-{i:05d}", "lang": lang, "label": label,
            "scenario": scenario["text"], "also": scenario.get("also", []), "exception": scenario.get("exception", False),
            "id_kind": scenario.get("id_kind", "none"),
            "length": pick(rng, spec["length"])["text"], "wording": pick(rng, spec["wording"])["text"],
            "style": "mail server" if label == "undeliverable" else pick(rng, spec["style"])["text"],
            "extras": "" if label == "undeliverable" else pick(rng, spec["extras"])["text"],
            "format": "plain" if label == "undeliverable" else pick_key(rng, spec["format"]),
            "request": pick_key(rng, spec["request"]), "sector": rng.choice(spec["sectors"]),
            "company": rng.choice(NAME_A) + rng.choice(NAME_B),
            "ticket": ticket(rng) if label != "undeliverable" and rng.random() < spec["ticket_share"] else "",
        })
    rng.shuffle(items)
    out = Path(args.out)
    out.mkdir(parents=True, exist_ok=True)
    if (out / "plan.jsonl").exists():
        raise SystemExit(f"{out / 'plan.jsonl'} exists already")
    system = SYSTEM.format(definitions=Path(args.definitions).read_text().strip())
    with open(out / "plan.jsonl", "w") as f:
        for item in items:
            f.write(json.dumps(item, ensure_ascii=False) + "\n")
    with open(out / "requests.jsonl", "w") as f:
        for r in range(0, len(items), PER_REQUEST):
            parts = [assignment(n, item) for n, item in enumerate(items[r:r + PER_REQUEST], 1)]
            f.write(json.dumps({"id": f"{spec['name']}-{args.seed}-r{r // PER_REQUEST:05d}", "system": system,
                                "user": "\n\n".join(parts), "schema": SCHEMA}, ensure_ascii=False) + "\n")
    print(f"{len(items)} e-mails planned: {dict(Counter(i['label'] for i in items))}")
    print(dict(Counter(i["lang"] for i in items)))


def assignment(n, item):
    lines = [f"Assignment {n}", f"Language: {LANGUAGES[item['lang']]}", f"Status: {item['label']}",
             f"Situation: {item['scenario']}"]
    if item["exception"]:
        lines.append("Note: this is the exception named in the definitions (deletion carried out, some records kept by law).")
    elif item["also"]:
        lines.append(f"Second status that is also in the e-mail: {', '.join(item['also'])}")
    lines += [f"The person had asked for: {'a copy of their data' if item['request'] == 'access' else 'deletion of their data'}"
              " (unless the situation says otherwise)",
              f"Company: {item['company']}, {item['sector']}", f"Writer and style: {item['style']}",
              f"Wording: {item['wording']}", f"Length: {item['length']}"]
    if item["extras"]:
        lines.append(f"Also contains: {item['extras']}")
    lines.append(f"Reference number: {item['ticket'] or 'none'}")
    return "\n".join(lines)


def to_html(rng, body):
    paragraphs = [p for p in re.split(r"\n\s*\n", body) if p.strip()]
    blocks = "\n".join("<p>" + "<br>\n".join(html.escape(line, quote=False) for line in p.splitlines()) + "</p>"
                       for p in paragraphs)
    if rng.random() < 0.5:
        return f"<html><body style=\"font-family:Arial\">{blocks}</body></html>"
    return ("<html><head><style>p{margin:8px}</style></head><body><table width=\"600\"><tr><td>"
            f"{blocks}</td></tr></table></body></html>")


def to_message(item, subject, body):
    rng = random.Random(item["id"])
    message = EmailMessage()
    domain = item["company"].lower() + ".example"
    sender = "mailer-daemon" if item["label"] == "undeliverable" and rng.random() < 0.5 else rng.choice(
        ["privacy", "info", "support", "service", "datenschutz", "dpo", "contact"])
    if item["label"] == "undeliverable":
        domain = "mx." + domain
    sent = datetime(2026, 1, 5, 9, tzinfo=timezone.utc) + timedelta(minutes=rng.randrange(480_000))
    message["From"] = f"{item['company']} <{sender}@{domain}>"
    message["To"] = "person@mailbox.example"
    message["Subject"] = " ".join(subject.split())
    message["Date"] = format_datetime(sent)
    if item["label"] == "auto_reply" and rng.random() < 0.3:
        message["Auto-Submitted"] = "auto-replied"
    if item["format"] == "html":
        message.set_content(to_html(rng, body), subtype="html")
        return message.as_string()
    if item["format"] == "quoted":
        head, text = QUOTED[item["lang"]]
        day = (sent - timedelta(days=rng.randrange(1, 25))).strftime("%d.%m.%Y, %H:%M")
        quoted = "\n".join("> " + line for line in text.splitlines())
        body = f"{body}\n\n{head.format(d=day, p='person@mailbox.example')}\n{quoted}\n"
    message.set_content(body)
    return message.as_string()


def build(args):
    out = Path(args.out)
    items = [json.loads(line) for line in open(out / "plan.jsonl")]
    written, problems = 0, Counter()
    with open(out / "examples.jsonl", "w") as f:
        for line in open(out / "answers.jsonl"):
            answer = json.loads(line)
            first = int(answer["id"].rsplit("r", 1)[1]) * PER_REQUEST
            group = items[first:first + PER_REQUEST]
            try:
                emails = {e["n"]: e for e in json.loads(answer["text"])["emails"]}
            except (ValueError, KeyError, TypeError):
                problems["unreadable answer"] += len(group)
                continue
            for n, item in enumerate(group, 1):
                if n not in emails:
                    problems["missing e-mail"] += 1
                    continue
                e = emails[n]
                f.write(json.dumps({
                    "id": item["id"], "lang": item["lang"], "status": item["label"], "evidence": e["evidence"],
                    "ticket_number": item["ticket"], "id_kind": item["id_kind"],
                    "also": item["also"], "scenario": item["scenario"],
                    "raw": to_message(item, e["subject"], e["body"])}, ensure_ascii=False) + "\n")
                written += 1
    print(f"{written} e-mails written to {out / 'examples.jsonl'}; problems: {dict(problems)}")


def main():
    parser = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    sub = parser.add_subparsers(required=True)
    p = sub.add_parser("plan")
    p.add_argument("--spec", required=True)
    p.add_argument("--count", type=int, default=50)
    p.add_argument("--seed", type=int, default=1)
    p.add_argument("--definitions", required=True, help="output of `setaright dataset prompt`")
    p.add_argument("--out", required=True)
    p.set_defaults(run=plan)
    b = sub.add_parser("build")
    b.add_argument("--out", required=True)
    b.set_defaults(run=build)
    args = parser.parse_args()
    args.run(args)


if __name__ == "__main__":
    main()
