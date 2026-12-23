// SPDX-License-Identifier: GPL-3.0-or-later
// Setaright screens. Plain JavaScript, no libraries. Every piece of data is
// put on the page as text (textContent), never as HTML, so nothing in an
// e-mail or a company record can become part of the page.
//
// The flow: set-up is language and
// countries, then a mailbox, then the companies found in it. The person's
// details are asked when the first requests are prepared, and the reply
// helper is offered when the first answer arrives. Home is one list with
// one status and one next step per company.
"use strict";

const invoke = (cmd, args) => window.__TAURI__.core.invoke(cmd, args || {});
let T = {};
const t = (id) => T[id] || id;
/** A text with {name} parts filled in. */
const tf = (id, vars) => ((vars.count === 1 && T[id + "#one"]) || t(id)).replace(/\{(\w+)\}/g, (_, k) => (vars[k] === undefined ? "" : String(vars[k])));

/** Builds an element: el("div", {class: "x", onclick: f}, child, "text"). */
function el(tag, attrs, ...children) {
  const node = document.createElement(tag);
  for (const [key, value] of Object.entries(attrs || {})) {
    if (value === null || value === undefined || value === false) continue;
    if (key.startsWith("on")) node.addEventListener(key.slice(2), value);
    else if (key === "class") node.className = value;
    // The window's security policy refuses style attributes; set through
    // the style object, the same rules apply.
    else if (key === "style") node.style.cssText = value;
    else node.setAttribute(key, value === true ? "" : value);
  }
  for (const child of children.flat(Infinity)) {
    if (child === null || child === undefined || child === false) continue;
    node.append(child instanceof Node ? child : document.createTextNode(String(child)));
  }
  return node;
}

function toast(text, bad) {
  // Only words are shown: a click event or other object handed on by
  // mistake is never printed as "[object …]".
  if (typeof text !== "string" || !text) return;
  const box = el("div", { class: "toast" + (bad ? " bad" : ""), role: "status" }, text);
  document.body.append(box);
  setTimeout(() => box.remove(), bad ? 7000 : 3500);
}
const fail = (e) => toast(String(e), true);

const main = () => document.getElementById("main");
/** Replaces a node's content; lists are unpacked and empty parts left out. */
function fill(node, ...children) {
  node.replaceChildren(...children.flat(Infinity).filter((c) => c !== null && c !== undefined && c !== false)
    .map((c) => (c instanceof Node ? c : document.createTextNode(String(c)))));
}

let ON_HOME = false;       // true while the home list is on screen
let LAST_CHECK = "";       // "Mail checked at 09:12", for the top bar

function show(...nodes) {
  ON_HOME = false;
  fill(main(), ...nodes);
  main().focus({ preventScroll: true });
  window.scrollTo(0, 0);
}

const lockIcon = () => {
  const ns = "http://www.w3.org/2000/svg";
  const svg = document.createElementNS(ns, "svg");
  svg.setAttribute("viewBox", "0 0 24 24");
  svg.setAttribute("aria-hidden", "true");
  const r = document.createElementNS(ns, "rect");
  for (const [k, v] of [["x", 4], ["y", 11], ["width", 16], ["height", 10], ["rx", 2]]) r.setAttribute(k, v);
  const p = document.createElementNS(ns, "path");
  p.setAttribute("d", "M8 11V7a4 4 0 0 1 8 0v4");
  svg.append(r, p);
  return svg;
};

// ----- top bar -----

function bar(active) {
  const tab = (id, label, go) => el("a", { class: id === active ? "on" : "", onclick: () => go(), "aria-current": id === active ? "page" : null }, label);
  const check = el("button", { class: "btn small", onclick: async () => {
    check.disabled = true;
    try { toast(await invoke("check_mail")); } catch (e) { fail(e); }
    check.disabled = false;
    openHome();
  } }, t("check-mail"));
  document.getElementById("bar").replaceChildren(
    el("div", { class: "brand" }, t("app-name")),
    el("nav", { class: "nav" }, tab("home", t("nav-home"), openHome), tab("set", t("nav-settings"), openSettings)),
    el("div", { class: "grow" }),
    el("span", { class: "checked", id: "lastcheck" }, LAST_CHECK),
    check,
    el("button", { class: "btn primary", onclick: () => openAsk() }, t("ask-company")));
}

/** The bar during set-up: no menu, only where the person is. */
function setupBar(step, view) {
  fill(document.getElementById("bar"),
    el("div", { class: "brand" }, t("app-name")),
    el("div", { class: "grow" }),
    view ? languageMenu(view, () => openSetup(step)) : null,
    el("span", { class: "step" }, tf("setup-step-of", { step, steps: 3 })));
}

/** Checking mail on its own, when the person chose "on opening and every
 *  6 hours" in the settings. The app decides whether a check is due; the
 *  screen only asks every few minutes. Reading only: nothing is sent. */
let AUTO_RUNNING = false;
async function autoCheck() {
  if (AUTO_RUNNING) return;
  AUTO_RUNNING = true;
  try {
    const r = await invoke("mail_check_auto");
    if (r) {
      LAST_CHECK = r.last_check;
      const span = document.getElementById("lastcheck");
      if (span) span.textContent = r.last_check;
      if (r.message) toast(r.message);
      if (r.message && ON_HOME) openHome();
    }
  } catch (e) {
    // A failed automatic check stays quiet; "Check mail" shows the reason.
  } finally {
    AUTO_RUNNING = false;
  }
}

function open(target) {
  const [kind, id] = String(target).split(":");
  if (kind === "reply") return openReply(Number(id));
  if (kind === "letter") return openLetter(Number(id));
  if (kind === "remind") return invoke("draft_reminder", { request: Number(id) }).then((l) => openLetter(l), fail);
  if (kind === "answer") return invoke("draft_clarification_reply", { request: Number(id) }).then((l) => openLetter(l), fail);
  if (kind === "request") return openRequest(Number(id));
  return openHome();
}

// ----- home: one list, one next step per company -----

let HOME_FILTER = "all";

async function openHome(note) {
  const [o, view] = await Promise.all([invoke("overview"), invoke("settings_view")]);
  LAST_CHECK = o.last_check;
  bar("home");
  if (note) toast(note);

  if (!o.lanes.length) {
    show(el("div", { class: "narrow center", style: "margin-top:40px" },
      el("h1", {}, t("home-empty-title")),
      el("p", { class: "lede", style: "margin-left:auto;margin-right:auto" }, t("home-empty-intro")),
      el("div", { class: "row", style: "justify-content:center" },
        el("button", { class: "btn primary big", onclick: () => openFind() }, t("home-find-button")),
        el("button", { class: "btn big", onclick: () => openAsk() }, t("ask-by-name")))));
    ON_HOME = true;
    return;
  }

  const groups = { all: o.lanes, needs: o.lanes.filter((l) => l.group === "needs"), wait: o.lanes.filter((l) => l.group === "wait"), done: o.lanes.filter((l) => l.group === "done") };
  if (!groups[HOME_FILTER].length) HOME_FILTER = "all";
  const list = el("div", { class: "list" });
  const tabs = el("div", { class: "tabs", role: "tablist" });
  const draw = () => {
    fill(tabs, ["all", "needs", "wait", "done"].map((k) =>
      el("button", { class: k === HOME_FILTER ? "on" : "", role: "tab", "aria-selected": k === HOME_FILTER ? "true" : "false", onclick: () => { HOME_FILTER = k; draw(); } },
        t("home-tab-" + k) + " " + groups[k].length)));
    fill(list, groups[HOME_FILTER].map((l) => {
      const go = el("button", { class: "btn" + (l.group === "needs" ? " primary" : ""), onclick: (e) => { e.stopPropagation(); open(l.action_target); } }, l.action);
      return el("div", { class: "item click", onclick: () => open(l.target) },
        el("span", { class: "av", "aria-hidden": "true" }, (l.company || "?").trim()[0].toUpperCase()),
        el("div", { class: "who" }, el("b", {}, l.company), el("span", {}, [l.sub, l.status_line].filter(Boolean).join(" · "))),
        el("span", { class: "tag " + l.status_tone }, l.status_tag),
        el("div", { class: "go" }, go));
    }));
  };
  draw();

  // The reply helper is offered when the first answer waits and the person
  // has not yet chosen whether to use it.
  const answerWaits = o.lanes.some((l) => String(l.action_target).startsWith("reply:"));
  const offer = answerWaits && view.local_ai === null ? helperOffer(view) : null;

  show(
    el("h1", {}, o.title),
    el("p", { class: "lede", style: "margin-bottom:22px" }, o.counts.replace(/\s{2,}/g, " · ") + " · " + o.today_long),
    offer, tabs, list,
    el("p", { class: "tiny", style: "margin-top:14px" }, t("overdue-note")));
  ON_HOME = true;
}

/** "Your first answer has arrived": download the reply helper, or sort by hand. */
function helperOffer(view) {
  const box = el("div", { class: "card pad offer" });
  const byHand = el("button", { class: "btn", onclick: async () => {
    await invoke("settings_set", { key: "local-ai", value: "off" }).catch(fail); openHome();
  } }, t("helper-by-hand"));
  const get = el("button", { class: "btn primary", onclick: async () => {
    try {
      await invoke("settings_set", { key: "local-ai", value: "on" });
      if (!view.model.ready && view.model.offers.length) {
        await invoke("model_download", { model: view.model.offers[0].key });
        fill(box, el("div", { style: "flex:1 1 360px" }, el("h3", {}, t("helper-downloading")), downloadProgress(() => openHome())));
      } else openHome();
    } catch (e) { fail(e); }
  } }, t("helper-download"));
  fill(box,
    el("div", {}, el("h3", { style: "margin:0 0 4px" }, t("helper-offer-title")), el("p", { class: "small muted", style: "margin:0" }, t("helper-offer-text"))),
    el("div", { class: "row" }, byHand, get));
  return box;
}

/** A running model download: progress, a stop button, then `done`. */
function downloadProgress(done) {
  const box = el("div", {});
  const progress = el("div", { class: "progress", style: "margin:8px 0" }, el("i", { style: "width:0%" }));
  const line = el("p", { class: "small", style: "margin:6px 0" });
  const stop = el("button", { class: "btn small", onclick: () => invoke("model_download_cancel").catch(fail) }, t("ai-download-cancel"));
  fill(box, progress, line, stop);
  const timer = setInterval(async () => {
    const s = await invoke("model_download_status").catch(() => null);
    if (!s) return;
    progress.firstChild.style.width = s.percent + "%";
    line.textContent = s.text;
    if (!s.running) { clearInterval(timer); if (s.finished) toast(s.finished, !s.ok); done(); }
  }, 1000);
  return box;
}

// ----- set-up: language and countries, a mailbox, the companies -----

async function openSetup(step) {
  const view = await invoke("settings_view");
  setupBar(step, step === 1 ? view : null);
  if (step === 1) {
    const go = el("button", { class: "btn primary", onclick: async () => {
      go.disabled = true;
      // The directory comes with the app's own data; fetched here only if missing.
      if (!view.directory) { try { await invoke("directory", { action: "download" }); } catch (e) { fail(e); } }
      openSetup(2);
    } }, t("setup-next"));
    show(el("div", { class: "narrow", style: "max-width:600px" },
      el("h1", { style: "font-size:40px" }, t("welcome-title")),
      el("p", { class: "lede" }, t("welcome-intro")),
      el("div", { class: "card pad" }, countryPicker(view, () => openSetup(1))),
      el("div", { class: "row end", style: "margin-top:24px" }, go)));
    return;
  }
  if (step === 2) {
    if (view.has_accounts) return openFind({ setup: true });
    show(el("div", { class: "narrow center", style: "max-width:600px" },
      el("h1", { style: "font-size:36px" }, t("connect-title")),
      el("p", { class: "lede" }, t("connect-intro")),
      el("div", { class: "signin", style: "margin:0 auto" }, signInBlock(() => openFind({ setup: true }), true)),
      el("div", { class: "note lock", style: "margin:32px auto 0;max-width:520px" }, lockIcon(), el("span", {}, t("connect-privacy"))),
      el("p", { style: "margin-top:18px" }, el("button", { class: "link", onclick: async () => {
        await invoke("settings_set", { key: "setup-done", value: "yes" }).catch(fail); openAsk();
      } }, t("connect-skip")))));
    return;
  }
  return openFind({ setup: true });
}

/** Sign in with Outlook.com or Gmail, or another mailbox with a password.
 *  The address is never asked for a browser sign-in: the provider says
 *  which mailbox was signed in to. */
function signInBlock(onDone, big) {
  const size = big ? " big" : "";
  const signInWith = (provider, label) => {
    const b = el("button", { class: "btn primary wide" + size, onclick: async () => {
      b.disabled = true; b.textContent = t("signin-waiting");
      try { toast(await invoke("account_sign_in", { email: "", provider })); onDone(); }
      catch (e) { fail(e); b.disabled = false; b.textContent = t(label); }
    } }, t(label));
    return b;
  };
  const email = el("input", { class: "input", type: "email", autocomplete: "email", placeholder: t("mailbox-email"), "aria-label": t("mailbox-email") });
  const password = el("input", { class: "input", type: "password", autocomplete: "off", placeholder: t("mailbox-password"), "aria-label": t("mailbox-password") });
  const own = {};
  for (const k of ["imap_host", "imap_port", "smtp_host", "smtp_port"]) own[k] = el("input", { class: "input", placeholder: k.replace("_", " "), "aria-label": k });
  const starttls = el("input", { type: "checkbox", id: "starttls" });
  const handOnly = el("input", { type: "checkbox", id: "handonly" });
  const connect = el("button", { class: "btn primary", onclick: async () => {
    connect.disabled = true;
    const servers = own.imap_host.value ? { imap_host: own.imap_host.value, imap_port: Number(own.imap_port.value || 993), smtp_host: own.smtp_host.value, smtp_port: Number(own.smtp_port.value || 465), starttls: starttls.checked } : null;
    try {
      toast(await invoke("account_add", { email: email.value, password: handOnly.checked ? null : password.value, handOnly: handOnly.checked, servers }));
      password.value = "";
      onDone();
    } catch (e) { password.value = ""; fail(e); connect.disabled = false; if (!email.value.trim()) email.focus(); }
  } }, t("mailbox-connect"));
  // While the address is typed: what to switch on at that provider first.
  const guide = el("div", { class: "guide", "aria-live": "polite" }, el("p", { class: "tiny", style: "margin:0" }, t("provider-guide-empty")));
  let guideTimer = null;
  email.addEventListener("input", () => {
    clearTimeout(guideTimer);
    guideTimer = setTimeout(async () => {
      const g = email.value.includes("@") ? await invoke("provider_guide", { email: email.value }).catch(() => null) : null;
      if (!g) return fill(guide, el("p", { class: "tiny", style: "margin:0" }, t("provider-guide-empty")));
      fill(guide, el("h4", {}, g.title), el(g.steps.length > 1 ? "ol" : "div", {}, g.steps.map((s) => el(g.steps.length > 1 ? "li" : "p", {}, s))));
    }, 250);
  });
  const other = el("details", { class: "card pad", style: "text-align:left;margin-top:4px" },
    el("summary", {}, ...keepTogether(t("mailbox-other"))),
    el("div", { class: "field" }, email), guide, el("div", { class: "field" }, password),
    el("p", { class: "tiny", style: "margin:-6px 0 12px" }, t("mailbox-password-note")),
    el("details", { style: "margin:0 0 14px" }, el("summary", { class: "small" }, "IMAP / SMTP"),
      el("div", { class: "grid2" }, own.imap_host, own.imap_port, own.smtp_host, own.smtp_port),
      el("label", { class: "check small", for: "starttls", style: "margin-top:10px" }, starttls, "STARTTLS (587)")),
    el("label", { class: "check small", for: "handonly", style: "margin:0 0 14px" }, handOnly, t("mailbox-hand-only")),
    connect);
  return el("div", { class: "stack", style: "gap:12px" }, signInWith("microsoft", "signin-microsoft"), signInWith("google", "signin-google"), other);
}

/** A label like "Another mailbox (GMX, web.de, Posteo …)": the part in
 *  brackets moves to the next line as a whole when the line is too short,
 *  instead of breaking off its last characters. */
function keepTogether(label) {
  const at = label.indexOf(" (");
  if (at < 0) return [label];
  return [label.slice(0, at + 1), el("span", { class: "nowrap" }, label.slice(at + 1))];
}

// ----- companies found in the mailboxes -----

let KIND = "access";

/** The companies that write to the person, to tick. Nothing is ticked in
 *  advance and nothing is sent here: ticked companies get requests that
 *  the person checks and sends one by one. */
async function openFind(opts) {
  const setup = opts && opts.setup;
  if (setup) setupBar(3); else bar("home");
  let v = await invoke("found_view");
  const holder = el("div", {});
  show(holder);

  const scan = async () => {
    fill(holder, el("div", { class: "narrow center", style: "margin-top:90px;max-width:520px" },
      el("div", { class: "progress" }, el("i", { style: "width:60%" })),
      el("h1", { style: "font-size:28px;margin-top:28px" }, t("found-scanning")),
      el("p", { class: "muted" }, t("found-scanning-note"))));
    try { v = await invoke("scan_mailboxes"); } catch (e) { fail(e); }
    draw();
  };

  const draw = () => {
    if (!v.can_scan) {
      return fill(holder, el("div", { class: "narrow" }, el("h1", {}, t("found-title")),
        el("p", { class: "lede" }, t("found-need-mailbox")),
        el("div", { class: "signin" }, signInBlock(() => openFind(opts)))));
    }
    if (!v.scanned) return scan();
    const rows = v.rows;
    const boxes = [];
    const prepare = el("button", { class: "btn primary wide big", disabled: true, onclick: async () => {
      const slugs = boxes.filter((b) => b.checked).map((b) => b.dataset.slug);
      prepare.disabled = true;
      try {
        await withDetails(async () => {
        const r = await invoke("found_draft", { slugs, kind: KIND });
        if (setup) await invoke("settings_set", { key: "setup-done", value: "yes" }).catch(() => {});
        // The requests open one by one, so only what was left out is told.
        const notes = r.drafted.length ? r.message.split("\n").slice(1).join("\n") : r.message;
        await startRequests(r.drafted);
        if (notes) toast(notes);
        });
      } catch (e) { fail(e); prepare.disabled = false; }
    } });
    const count = () => {
      const n = boxes.filter((b) => b.checked).length;
      prepare.textContent = tf("prepare-requests", { count: n });
      prepare.disabled = n === 0;
    };
    const row = (r) => {
      const can = !r.already && (r.has_email || r.by_post);
      const box = el("input", { type: "checkbox", "data-slug": r.slug, "aria-label": r.name, onchange: count });
      if (can) boxes.push(box);
      const sub = r.already ? t("found-already")
        : r.by_post ? t("by-post-short")
        : !r.has_email ? t("found-no-email") : tf("found-wrote", { date: r.last, count: r.messages });
      const pickAddress = !r.already && !r.has_email
        ? el("button", { class: "btn small", onclick: () => openAsk({ slug: r.slug, name: r.name, email: null, post: null, notes: [], senders: r.senders || [] }) }, t("choose-address"))
        : null;
      return el(can ? "label" : "div", { class: "item" + (can ? " click" : " off") },
        can ? box : el("span", { style: "width:20px" }),
        el("span", { class: "av", "aria-hidden": "true" }, r.name.trim()[0].toUpperCase()),
        el("div", { class: "who" }, el("b", {}, r.name), el("span", {}, sub)),
        pickAddress || el("span", { class: "count" }, r.wrote_to));
    };
    const SHOWN = 30;
    const list = el("div", { class: "list" }, rows.slice(0, SHOWN).map(row));
    const more = rows.length > SHOWN ? el("button", { class: "link", onclick: () => { list.append(...rows.slice(SHOWN).map(row)); more.remove(); } }, tf("found-show-all", { count: rows.length - SHOWN })) : null;
    count();
    const kinds = kindChoice(() => {});
    fill(holder,
      el("div", { class: "split" },
        el("div", { class: "main" },
          el("h1", {}, rows.length ? tf("found-heading", { count: rows.length }) : t("found-empty")),
          el("p", { class: "lede", style: "margin-bottom:20px" }, rows.length ? t("found-tick") : v.summary),
          v.problems.map((p) => el("p", { class: "problem" }, p)),
          rows.length ? list : null, more,
          el("p", { class: "tiny", style: "margin:16px 0 8px" }, v.summary),
          el("div", { class: "row", style: "gap:24px" },
            el("button", { class: "link", onclick: scan }, t("found-scan-again")),
            el("button", { class: "link", onclick: () => openAsk() }, t("ask-by-name")))),
        rows.length ? el("aside", { class: "aside card pad" },
          el("h2", {}, t("want-title")), kinds,
          el("div", { style: "margin-top:22px" }, prepare),
          el("p", { class: "tiny", style: "margin:12px 0 0" }, t("found-nothing-sent"))) : null));
  };
  draw();
}

/** "Tell me what you have" or "Delete my data". */
function kindChoice(onChange) {
  const box = el("div", { class: "choices" });
  const option = (value, title, desc) => el("button", { class: "choice" + (KIND === value ? " on" : ""), "aria-pressed": KIND === value ? "true" : "false", onclick: () => { KIND = value; draw(); onChange(value); } },
    el("b", {}, title), el("span", {}, desc));
  const draw = () => fill(box, option("access", t("want-access"), t("want-access-desc")), option("erasure", t("want-erasure"), t("want-erasure-desc")));
  draw();
  return box;
}

// ----- requests to check and send, one by one -----

/** Name and address go into every request, so they are asked before the
 *  first ones are drafted; then `then` runs. */
async function withDetails(then) {
  const items = await invoke("profile");
  const has = (kind) => items.some((i) => i.kind === kind);
  if (!has("name") || !has("address")) return openWho(then);
  return then();
}

/** Each new request in turn, to read and send. */
function startRequests(ids) {
  if (!ids || !ids.length) return openHome();
  return openLetter(ids[0], { queue: ids, at: 0 });
}

/** "Who is asking?": name and address, asked once, when the first
 *  requests are prepared. Every field says itself what is missing. More
 *  former addresses and e-mail addresses can be added, each on its own row;
 *  they help a company find the person and go into a request only when
 *  ticked there. Saving twice adds nothing twice. */
async function openWho(then) {
  bar("home");
  const items = await invoke("profile").catch(() => []);
  const have = (kind) => items.filter((i) => i.kind === kind).map((i) => i.value.trim().toLowerCase());
  const input = (id, attrs) => el("input", Object.assign({ class: "input", id }, attrs));
  const known = items.find((i) => i.kind === "name" && !i.note) || items.find((i) => i.kind === "name");
  const name = input("who-name", { autocomplete: "name", value: known ? known.value : "" });
  const street = input("who-street", { autocomplete: "address-line1" });
  const postcode = input("who-postcode", { autocomplete: "postal-code", inputmode: "numeric" });
  const town = input("who-town", { autocomplete: "address-level2" });
  const required = [name, street, postcode, town];

  /** A field with its label and a line for what is wrong with it. */
  const field = (label, box, cls) => el("div", { class: "field " + (cls || "") },
    el("label", { for: box.id }, label), box, el("p", { class: "err", id: box.id + "-err", hidden: true }));
  const mark = (box, text) => {
    const line = document.getElementById(box.id + "-err");
    box.classList.toggle("bad", !!text);
    box.setAttribute("aria-invalid", text ? "true" : "false");
    if (text) box.setAttribute("aria-describedby", line.id); else box.removeAttribute("aria-describedby");
    line.textContent = text || "";
    line.hidden = !text;
  };
  for (const box of required) box.addEventListener("input", () => mark(box, ""));

  /** A list that grows by one row per click: former addresses, e-mails. */
  let rowId = 0;
  const growing = (kind, example) => {
    const list = el("div", { class: "rows" });
    const add = () => {
      const box = input(`who-${kind}-${++rowId}`, { type: kind === "email" ? "email" : "text", placeholder: example, "aria-label": t(kind === "email" ? "who-other" : "who-former") });
      box.addEventListener("input", () => mark(box, ""));
      const row = el("div", { class: "grow-row" },
        el("div", { class: "field", style: "flex:1;margin:0" }, box, el("p", { class: "err", id: box.id + "-err", hidden: true })),
        el("button", { class: "btn", onclick: () => row.remove() }, t("who-remove")));
      list.append(row);
      box.focus();
    };
    const button = el("button", { class: "link", onclick: add }, "+ " + t(kind === "email" ? "who-add-email" : "who-add-address"));
    return { list, button, boxes: () => [...list.querySelectorAll("input")] };
  };
  const addresses = growing("address", t("who-former-example"));
  const emails = growing("email", t("who-other-example"));

  const go = el("button", { class: "btn primary big", onclick: async () => {
    let first = null;
    for (const box of required) {
      const missing = !box.value.trim();
      mark(box, missing ? t("who-missing") : "");
      if (missing && !first) first = box;
    }
    for (const box of emails.boxes()) {
      const v = box.value.trim();
      const bad = v && (v.split("@").length !== 2 || /\s/.test(v) || !v.split("@")[1].includes("."));
      mark(box, bad ? t("who-email-bad") : "");
      if (bad && !first) first = box;
    }
    if (first) { first.focus(); return; }
    go.disabled = true;
    const save = async (kind, value, note) => {
      if (value && !have(kind).includes(value.toLowerCase())) await invoke("profile_add", { kind, value, note: note || "" });
    };
    try {
      // A changed name replaces the one shown, so the request carries the
      // name as typed here and not the old one as a "former name".
      await save("name", name.value.trim());
      if (known && known.value.trim().toLowerCase() !== name.value.trim().toLowerCase()) await invoke("profile_remove", { id: known.id });
      await save("address", street.value.trim() + "\n" + postcode.value.trim() + " " + town.value.trim());
      for (const box of addresses.boxes()) await save("address", box.value.trim(), t("who-former-note"));
      for (const box of emails.boxes()) await save("email", box.value.trim().toLowerCase());
      await then();
    } catch (e) { fail(e); go.disabled = false; }
  } }, t("who-save"));

  show(el("div", { class: "narrow" },
    el("h1", {}, t("who-title")),
    el("p", { class: "lede" }, t("who-intro")),
    el("section", { class: "card pad form" },
      el("h2", {}, t("who-now")),
      field(t("who-name"), name),
      field(t("who-street"), street),
      el("div", { class: "grid2" }, field(t("who-postcode"), postcode), field(t("who-town"), town))),
    el("section", { class: "card pad form", style: "margin-top:20px" },
      el("h2", { style: "margin-bottom:4px" }, t("who-optional")),
      el("p", { class: "small muted", style: "margin:0 0 20px" }, t("who-optional-note")),
      el("h3", {}, t("who-other-addresses")), addresses.list, addresses.button,
      el("h3", { style: "margin-top:24px" }, t("who-other-emails")), emails.list, emails.button),
    el("div", { class: "actions" }, el("button", { class: "btn big", onclick: () => openHome() }, t("later")), go)));
  (name.value ? street : name).focus();
}

// ----- one request: read, then send (or print) -----

async function openLetter(id, ctx, changed) {
  const l = await invoke("letter", { id });
  bar("home");
  if (changed) toast(t("letter-details-updated"));
  const queue = ctx && ctx.queue;
  const next = (note) => {
    if (queue && ctx.at + 1 < queue.length) return openLetter(queue[ctx.at + 1], { queue, at: ctx.at + 1 }).then(() => toast(note));
    return openHome(note);
  };
  const tick = el("input", { type: "checkbox", id: "readall" });
  const send = el("button", { class: "btn primary", onclick: async () => {
    send.disabled = true;
    try {
      if (l.by_post) { toast(await invoke("letter_pdf", { id, fingerprint: l.fingerprint, readAll: tick.checked })); openLetter(id, ctx); }
      else next(await invoke("send_letter", { id, fingerprint: l.fingerprint, readAll: tick.checked }));
    } catch (e) { fail(e); send.disabled = false; }
  } }, l.send_label);
  send.title = l.send_label;
  const paper = el("div", { class: "paper" },
    el("div", { class: "meta" },
      el("b", {}, t("field-to")), " ", l.by_post ? el("span", { style: "white-space:pre-line;display:inline-block;vertical-align:top" }, l.to) : l.to,
      el("br"), el("b", {}, t("field-from")), " ", l.from, el("br"),
      el("b", {}, t("field-subject")), " ", l.subject),
    el("div", { class: "letter" }, l.body));

  const postedOn = el("input", { type: "date", class: "input", style: "width:auto", value: l.today, max: l.today, "aria-label": t("posted-label") });
  const posted = l.printed && !l.sent ? el("div", { class: "card pad", style: "margin-bottom:20px" },
    el("h3", {}, t("posted-title")), el("p", { class: "small muted", style: "margin:0 0 12px" }, t("posted-intro")),
    el("div", { class: "row" }, el("label", { class: "small muted" }, t("posted-label")), postedOn,
      el("button", { class: "btn primary", onclick: async () => {
        try { next(await invoke("letter_posted", { id, on: postedOn.value })); } catch (e) { fail(e); }
      } }, t("posted-button")))) : null;

  // After a detail was ticked or unticked the list stays open and the
  // page where it was, so the change can be seen in the text above.
  const extras = l.sent ? null : el("details", { class: "card pad", style: "margin-top:16px", open: !!changed },
    el("summary", {}, t("letter-included")),
    el("div", { class: "stack" },
      l.details ? detailsForLetter(l, ctx) : null,
      l.languages ? el("label", { class: "small muted" }, t("language-menu") + " ",
        el("select", { style: "width:auto", onchange: async (e) => {
          try { await invoke("letter_language", { id: l.id, language: e.target.value }); } catch (err) { fail(err); }
          openLetter(l.id, ctx);
        } }, l.languages.map((c) => el("option", { value: c.code, selected: c.code === l.language }, c.name)))) : null,
      l.notes.length ? el("div", {}, el("h3", {}, t("letter-record-notes")), l.notes.map((n) => el("p", { class: "small muted", style: "margin:0 0 8px" }, n))) : null,
      el("p", { class: "tiny", style: "margin:0" }, t("letter-whole"))));

  const suggest = l.suggestable ? suggestAnswers(l, ctx) : null;
  const skip = queue ? el("button", { class: "btn", onclick: () => next(t("request-kept")) }, t("request-skip")) : null;
  const edit = l.editable && !l.sent ? el("button", { class: "btn", onclick: () => editLetter(l, paper, ctx) }, t("letter-edit")) : null;
  show(
    queue ? null : el("p", { class: "crumb" }, el("button", { class: "link", onclick: () => openHome() }, t("back-home"))),
    el("div", { class: "head" },
      el("div", {},
        queue ? el("p", { class: "kicker" }, tf("request-n-of", { n: ctx.at + 1, total: queue.length })) : null,
        el("h1", {}, l.title), el("p", { class: "muted", style: "margin:0" }, l.goes_via),
        l.sent ? el("span", { class: "tag good", style: "margin-top:8px" }, l.state_tag) : null),
      l.sent ? null : el("div", { class: "row end sendbar" },
        el("label", { class: "check small", for: "readall" }, tick, t("read-all-checkbox")), skip, edit, send)),
    posted, suggest, paper, extras, l.sent ? null : deleteRequest(l, next));
  if (changed && typeof changed === "number") window.scrollTo(0, changed);
}

/** Deleting a request that was not sent: one click to ask, a second to
 *  do it, so a slip of the mouse loses nothing. */
function deleteRequest(l, next) {
  let armed = false;
  const button = el("button", { class: "btn danger", onclick: async () => {
    if (!armed) { armed = true; button.textContent = t("draft-delete-confirm"); return; }
    button.disabled = true;
    try { await next(await invoke("draft_delete", { id: l.id })); } catch (e) { fail(e); button.disabled = false; }
  } }, t("draft-delete"));
  return el("div", { class: "row", style: "margin-top:24px" }, button, el("span", { class: "tiny" }, t("draft-delete-note")));
}

/** Suggested answers to a company's question, from the helper on this computer. */
function suggestAnswers(l, ctx) {
  const list = el("div", { class: "stack", style: "margin-top:12px" });
  const ask = el("button", { class: "btn", onclick: async () => {
    ask.disabled = true;
    fill(list, el("p", { class: "small muted", style: "margin:0" }, t("suggest-working")));
    try {
      const answers = await invoke("suggest_answers", { draft: l.id });
      fill(list, answers.map((a) => el("div", { class: "card pad" },
        el("p", { style: "margin:0 0 10px" }, a),
        el("button", { class: "btn primary", onclick: async () => {
          try {
            await invoke("letter_edit", { id: l.id, subject: l.subject, body: l.body.replace(/\[\[[^\]]*\]\]/, () => a) });
            openLetter(l.id, ctx);
          } catch (e) { fail(e); }
        } }, t("suggest-pick")))));
    } catch (e) { fill(list); fail(e); }
    ask.disabled = false;
  } }, t("suggest-button"));
  return el("div", { class: "card pad", style: "margin-bottom:20px" },
    l.question ? el("blockquote", { class: "asked" }, l.question) : null,
    el("p", { class: "small muted", style: "margin:0 0 12px" }, t("suggest-intro")), ask, list);
}

/** Changing one request's wording by hand. Saving shows it again; it has
 *  to be read and ticked again before it can be sent. */
function editLetter(l, paper, ctx) {
  const subject = el("input", { class: "input", value: l.subject, "aria-label": t("letter-edit-subject") });
  const body = el("textarea", { class: "input", rows: 22, style: "font-family:var(--letter);font-size:15px", "aria-label": t("letter-edit") });
  body.value = l.body;
  const save = el("button", { class: "btn primary", onclick: async () => {
    save.disabled = true;
    try { await invoke("letter_edit", { id: l.id, subject: subject.value, body: body.value }); toast(t("letter-edited")); openLetter(l.id, ctx); }
    catch (e) { fail(e); save.disabled = false; }
  } }, t("letter-edit-save"));
  fill(paper,
    el("p", { class: "note", style: "margin:0 0 14px" }, t("letter-edit-note")),
    el("div", { class: "field" }, el("label", {}, t("letter-edit-subject")), subject),
    body,
    el("div", { class: "row", style: "margin-top:12px" }, save, el("button", { class: "btn", onclick: () => openLetter(l.id, ctx) }, t("letter-edit-cancel"))));
  body.focus();
}

/** Which of the person's details go into this request. */
function detailsForLetter(l, ctx) {
  const boxes = l.details.map((d) => el("input", { type: "checkbox", checked: d.picked, "data-id": String(d.id) }));
  const save = async () => {
    boxes.forEach((b) => { b.disabled = true; });
    const ids = boxes.filter((b) => b.checked).map((b) => Number(b.dataset.id));
    try { await invoke("letter_details", { id: l.id, ids }); openLetter(l.id, ctx, window.scrollY || true); }
    catch (e) { fail(e); openLetter(l.id, ctx); }
  };
  boxes.forEach((b) => b.addEventListener("change", save));
  return el("div", {},
    el("h3", {}, t("letter-details-title")),
    el("p", { class: "tiny", style: "margin:0 0 10px" }, t("letter-details-always")),
    l.details.length === 0
      ? el("p", { class: "small muted" }, t("letter-details-none"))
      : el("div", { class: "picks" }, l.details.map((d, i) =>
          el("label", { class: "check" }, boxes[i], el("span", {}, el("span", { style: "white-space:pre-line" }, d.value), d.note ? el("small", {}, d.note) : null)))),
    el("p", { class: "tiny", style: "margin:10px 0 0" }, t("letter-details-minimal")));
}

// ----- an answer from a company -----

async function openReply(id) {
  const r = await invoke("reply", { id });
  bar("home");
  const decide = async (choice, label) => {
    try { await invoke("decide", { id, choice, label }); openHome(t("label-saved")); }
    catch (e) { fail(e); }
  };
  const mail = el("div", { class: "paper mail" },
    el("div", { class: "meta" }, el("b", {}, t("reply-meta-from")), " ", r.sender, " · ", r.received, el("br"), el("b", {}, t("reply-meta-subject")), " ", r.subject),
    el("div", { class: "letter" }, r.before, r.marked ? el("mark", {}, r.marked) : null, r.after),
    r.notes.map((n) => el("p", { class: "tiny", style: "margin:14px 0 0" }, n)),
    r.hidden.length ? el("div", { class: "hidden" }, el("p", {}, t("hidden-text-note")), el("ul", {}, r.hidden.map((h) => el("li", {}, h)))) : null);

  // Under "No, it's something else" the suggested label is left out.
  const others = r.suggestion && !r.confirmed ? r.labels.filter((c) => c.id !== r.suggestion.id) : r.labels;
  const labels = el("div", { class: "labels" }, others.map((c) =>
    el("button", { class: "btn" + (r.confirmed && c.id === r.label_id ? " on" : ""), onclick: () => decide("label", c.id) }, c.name, el("span", {}, c.desc))));
  let side;
  if (r.suggestion && !r.confirmed) {
    labels.hidden = true;
    side = [
      el("p", { class: "small muted", style: "margin:0" }, t("looks-like")),
      el("p", { class: "verdict" }, r.suggestion.name),
      el("p", { class: "small muted", style: "margin:0 0 18px" }, r.suggestion.desc + " " + t("suggestion-basis")),
      el("div", { class: "stack", style: "gap:10px" },
        el("button", { class: "btn primary", onclick: () => decide("accept") }, r.accept_label),
        el("button", { class: "btn", onclick: () => { labels.hidden = !labels.hidden; } }, t("something-else"))),
      labels];
  } else if (r.confirmed) {
    side = [
      el("p", { class: "small muted", style: "margin:0" }, t("label-heading")),
      el("p", { class: "verdict" }, r.label),
      el("p", { class: "small muted", style: "margin:0 0 12px" }, r.decided),
      el("details", {}, el("summary", { class: "small" }, t("classify-otherwise")), labels)];
  } else {
    side = [
      el("h2", { style: "margin:0 0 4px" }, t("what-does-it-say")),
      r.no_suggestion_note ? el("p", { class: "small muted", style: "margin:0" }, r.no_suggestion_note) : null,
      labels];
  }
  show(
    el("p", { class: "crumb" }, el("button", { class: "link", onclick: () => openHome() }, t("back-home")),
      " · ", el("button", { class: "link", onclick: () => openRequest(r.request_id) }, t("reply-to-request"))),
    el("h1", { style: "font-size:28px;margin-bottom:22px" }, r.title),
    el("div", { class: "split" },
      el("div", { class: "main" }, mail),
      el("aside", { class: "aside card pad" }, side,
        el("p", { class: "tiny", style: "margin:18px 0 0" }, t("labels-fixed-note")),
        el("div", { style: "margin-top:14px" }, confirmButton(t("reply-delete"), t("reply-delete-confirm"), t("reply-delete-yes"), async () => {
          toast(await invoke("reply_delete", { id })); openHome();
        })))));
}

// ----- ask a company: search by name -----

/** Searching the directory, or one company handed in (from the mailbox
 *  list, when its record has no address). A company without an e-mail
 *  address gets a field for one, with the addresses it wrote from. */
async function openAsk(company) {
  bar("home");
  const mailboxes = await invoke("accounts").catch(() => []);
  const results = el("div", { class: "list", style: "margin-top:12px" });
  const panel = el("div", {});
  let timer = null;
  const allBox = el("input", { type: "checkbox", id: "allcountries" });

  const pick = (c) => {
    fill(results);
    let from = (mailboxes.find((m) => m.connected) || mailboxes[0] || {}).label;
    const fromChoice = mailboxes.length > 1
      ? el("div", { class: "field" }, el("label", { for: "sendfrom" }, t("send-from")),
          el("select", { id: "sendfrom", onchange: (e) => { from = e.target.value; } },
            mailboxes.map((m) => el("option", { value: m.label, selected: m.label === from }, m.email))))
      : null;
    const draft = (to) => withDetails(async () => {
      try { await startRequests([await invoke("draft_new", { slug: c.slug, kind: KIND, account: from || null, to: to || null })]); }
      catch (e) { fail(e); }
    });
    let addressPart;
    let buttons = el("button", { class: "btn primary", style: "margin-top:24px", onclick: () => draft(null) }, t("draft-button"));
    if (c.email) {
      addressPart = el("p", { class: "muted", style: "margin:0 0 18px" }, tf("goes-to", { address: c.email }));
    } else {
      const typed = el("input", { class: "input", id: "typed", type: "email", placeholder: t("typed-example") });
      const warn = el("p", { class: "small problem", style: "margin:6px 0 0", hidden: true }, t("no-reply-warning"));
      const check = () => { warn.hidden = !(c.senders || []).some((s) => s.no_reply && s.address === typed.value.trim().toLowerCase()) && !/^(no-?reply|do-?not-?reply)@/i.test(typed.value.trim()); };
      typed.addEventListener("input", check);
      addressPart = el("div", { style: "margin:0 0 18px" },
        el("p", { class: "muted", style: "margin:0 0 14px" }, c.post ? t("no-email-has-post") : t("no-email-in-record")),
        el("label", { class: "label", for: "typed" }, t("typed-label")), typed, warn,
        (c.senders || []).length ? el("div", {}, el("p", { class: "tiny", style: "margin:12px 0 6px" }, t("senders-found")),
          el("div", { class: "senders" }, c.senders.map((s) => el("button", { class: "btn small", onclick: () => { typed.value = s.address; check(); } },
            tf("sender-choice", { address: s.address, count: s.messages }))))) : null,
        el("p", { class: "tiny", style: "margin:10px 0 0" }, t("privacy-policy-tip")));
      buttons = el("div", { class: "row", style: "margin-top:24px" },
        el("button", { class: "btn primary", onclick: () => { if (!typed.value.trim()) { typed.focus(); return; } draft(typed.value); } }, t("write-to-address")),
        c.post ? el("button", { class: "btn", onclick: () => draft(null) }, t("write-by-post")) : null);
    }
    fill(panel, el("div", { class: "card pad", style: "margin-top:16px" },
      el("h2", {}, c.name),
      c.notes.map((n) => el("p", { class: "note", style: "margin:0 0 12px" }, n)),
      addressPart,
      el("h3", {}, t("want-title")), kindChoice(() => {}),
      el("div", { style: "margin-top:16px" }, fromChoice),
      buttons));
  };

  const search = el("input", { class: "input big", id: "search", placeholder: t("search-company"), "aria-label": t("search-company"), oninput: () => {
    clearTimeout(timer);
    fill(panel);
    timer = setTimeout(async () => {
      const found = search.value.trim() ? await invoke("company_search", { text: search.value, all: allBox.checked }).catch((e) => { fail(e); return []; }) : [];
      fill(results, ...(search.value.trim() && !found.length ? [el("p", { class: "empty" }, t("search-none"))] : found.map((c) =>
        el("button", { class: "item click", style: "width:100%;text-align:left;border-left:0;border-right:0;border-bottom:0;background:none;font:inherit;color:inherit", onclick: () => { search.value = c.name; pick(c); } },
          el("div", { class: "who" }, el("b", {}, c.name), el("span", {}, c.email || (c.post ? t("by-post-short") : t("found-no-email"))))))));
      results.hidden = !results.childNodes.length;
    }, 180);
  } });
  results.hidden = true;
  allBox.addEventListener("change", () => search.dispatchEvent(new Event("input")));
  show(el("div", { class: "narrow", style: "max-width:720px" },
    el("h1", {}, t("ask-title")),
    el("p", { class: "lede", style: "margin-bottom:20px" }, t("ask-intro"), " ", el("button", { class: "link", style: "font-size:inherit", onclick: () => openFind() }, t("find-in-mailbox")), "."),
    el("label", { class: "label", for: "search" }, t("search-label")), search,
    el("label", { class: "check small", for: "allcountries", style: "margin-top:10px" }, allBox, t("search-all-countries")),
    results, panel));
  if (company) { search.value = company.name; pick(company); } else search.focus();
}

// ----- one request's history -----

async function openRequest(id) {
  const r = await invoke("request_view", { id });
  bar("home");
  const tl = el("ol", { class: "tl" }, r.events.map((e) =>
    el("li", {}, el("div", { class: "d" }, e.day), el("div", { class: "m " + e.tone }),
      el("div", { class: "c" }, el("b", {}, e.title), e.text ? el("p", {}, e.text) : null,
        e.target ? el("button", { class: "link", onclick: () => open(e.target) }, t("todo-reply-action")) : null))));
  // One line on what happens next, with the one thing to do if there is one.
  const act = r.next_reply ? el("button", { class: "btn primary", onclick: () => open(r.next_reply) }, t("todo-reply-action"))
    : r.answer_request ? el("button", { class: "btn primary", onclick: () => open("answer:" + r.request_id) }, t("todo-answer-action"))
    : r.remind ? el("button", { class: "btn primary", onclick: () => open("remind:" + r.request_id) }, t("todo-overdue-action")) : null;
  show(
    el("p", { class: "crumb" }, el("button", { class: "link", onclick: () => openHome() }, t("back-home"))),
    el("div", { class: "head" },
      el("div", {}, el("h1", {}, r.company), el("p", { class: "muted", style: "margin:0" }, r.summary))),
    el("div", { class: "next card " + r.status_tone },
      el("div", {}, el("span", { class: "tag " + r.status_tone }, r.status_tag), el("p", {}, r.next)), act),
    el("div", { class: "split" },
      el("div", { class: "main card pad" }, el("h2", {}, t("history-title")), tl),
      el("div", { class: "aside card pad" },
        el("dl", { class: "facts" },
          el("dt", {}, t("field-to")), el("dd", {}, r.to),
          r.address_source ? el("dt", {}, t("field-address-from")) : null, r.address_source ? el("dd", {}, r.address_source) : null,
          el("dt", {}, t("history-due")), el("dd", {}, r.due),
          r.due_paused ? el("dt", {}, t("history-due-paused")) : null, r.due_paused ? el("dd", {}, r.due_paused) : null),
        r.rules.length ? el("details", {}, el("summary", { class: "small" }, t("how-computed")),
          el("ul", { class: "small rules" }, r.rules.map((x) => el("li", {}, x)))) : null,
        r.overdue ? el("p", { class: "tiny", style: "margin-top:14px" }, t("overdue-note")) : null)));
}

// ----- settings -----

function section(title, intro, ...content) {
  return el("section", { class: "card section" }, el("h2", {}, title), intro ? el("p", { class: "small muted" }, intro) : null, ...content);
}

async function openSettings() {
  bar("set");
  const view = await invoke("settings_view");
  const mail = el("select", { style: "width:100%;max-width:440px", "aria-label": t("settings-mail-check"), onchange: async (e) => { await invoke("settings_set", { key: "mail-check", value: e.target.value }).catch(fail); toast(t("settings-saved")); } },
    ["on-request", "every-6-hours"].map((v) => el("option", { value: v, selected: v === view.mail_check }, t("setting-mail-check-" + v))));
  show(el("h1", { style: "margin-bottom:24px" }, t("settings-title")),
    el("div", { class: "stack", style: "max-width:800px" },
      section(t("mailboxes-title"), t("mailboxes-reads-only"), await mailboxList(openSettings), el("div", { class: "signin", style: "margin-top:14px" }, signInBlock(openSettings))),
      section(t("settings-mail-check"), null, mail),
      section(t("details-title"), t("details-intro"), await detailsBlock(openSettings)),
      section(t("settings-language"), null, languageMenu(view, openSettings)),
      section(t("settings-countries"), null, countryPicker(view, openSettings)),
      section(t("helper-title"), t("helper-settings-intro"), helperSettings(view)),
      section(t("settings-updates"), null, updateBlock(view)),
      section(t("companies-title"), null, directoryLine(view), await extraListsBlock()),
      section(t("settings-more"), null,
        el("details", {}, el("summary", {}, t("settings-letter-texts")), await letterTextsBlock()),
        el("details", { style: "margin-top:14px" }, el("summary", {}, t("notices-title")), noticesBlock()),
        el("details", { style: "margin-top:14px" }, el("summary", {}, t("settings-stored-replies")),
          el("p", { class: "small muted", style: "margin:0 0 8px" }, t("replies-keep-note")),
          confirmButton(t("replies-delete-all"), t("replies-delete-all-confirm"), t("reply-delete-yes"), async () => {
            toast(await invoke("replies_delete_all")); openSettings();
          }))),
      section(t("about-title"), null, aboutBlock(view))));
}

async function mailboxList(onChange) {
  const accounts = await invoke("accounts");
  if (!accounts.length) return el("p", { class: "small muted" }, t("mailbox-none"));
  return el("div", {}, accounts.map((a) => el("div", { class: "acct" },
    el("span", { class: "av", "aria-hidden": "true" }, a.email[0].toUpperCase()),
    el("div", { class: "who" }, el("b", {}, a.email), el("div", { class: "how" }, a.how)),
    el("button", { class: "btn small", onclick: async () => { await invoke("account_remove", { label: a.label }).catch(fail); onChange(); } }, t("mailbox-remove")))));
}

const KINDS = ["name", "email", "address", "phone", "birthdate"];

async function detailsBlock(onChange) {
  const items = await invoke("profile");
  return el("div", { class: "stack", style: "gap:28px;margin-top:20px" }, KINDS.map((kind) => {
    const value = el(kind === "address" ? "textarea" : "input", { class: "input", "aria-label": t("kind-" + kind), rows: kind === "address" ? 2 : null, type: kind === "email" ? "email" : "text", placeholder: t("kind-" + kind) });
    const note = el("input", { class: "input", placeholder: t("detail-note"), "aria-label": t("detail-note") });
    const add = el("button", { class: "btn small", onclick: async () => {
      try { await invoke("profile_add", { kind, value: value.value, note: note.value }); onChange(); } catch (e) { fail(e); }
    } }, t("detail-add"));
    const mine = items.filter((i) => i.kind === kind);
    return el("div", {},
      el("h3", { style: "margin:0 0 6px" }, t("kind-" + kind)),
      mine.map((i) => el("div", { class: "acct" }, el("div", { class: "who", style: "white-space:pre-line" }, i.value, i.note ? el("div", { class: "how" }, i.note) : null),
        el("button", { class: "btn small", onclick: async () => { await invoke("profile_remove", { id: i.id }).catch(fail); onChange(); } }, t("detail-remove")))),
      el("details", { style: "margin-top:12px" }, el("summary", { class: "small", style: "font-weight:500;color:var(--act)" }, "+ " + t("detail-add")),
        el("div", { class: "grid2" }, value, note), el("div", { style: "margin-top:16px" }, add)));
  }));
}

/** A list of the person's countries as chips, with a menu to add one. */
function countryPicker(view, onChange) {
  const chosen = view.countries.map((c) => c.code);
  const save = async (codes) => {
    try { await invoke("settings_set", { key: "countries", value: codes.join(",") }); onChange(); } catch (e) { fail(e); }
  };
  const chips = el("div", { class: "chips" }, view.countries.slice(1).map((c) =>
    el("span", { class: "chip" }, c.name, el("button", { class: "x", "aria-label": t("detail-remove") + " " + c.name, onclick: () => save(chosen.filter((x) => x !== c.code)) }, "✕"))));
  const add = el("select", { style: "width:auto", "aria-label": t("country-add"), onchange: (e) => { if (e.target.value) save([...chosen, e.target.value]); } },
    el("option", { value: "" }, t("country-add")),
    view.all_countries.filter((c) => !chosen.includes(c.code)).map((c) => el("option", { value: c.code }, c.name)));
  const home = el("select", { id: "home-country", onchange: (e) => save([e.target.value, ...chosen.filter((x) => x !== e.target.value)]) },
    view.all_countries.map((c) => el("option", { value: c.code, selected: c.code === chosen[0] }, c.name)));
  return el("div", {},
    el("div", { class: "field" }, el("label", { for: "home-country" }, t("country-home-question")), home),
    el("span", { class: "label" }, t("country-others")), chips, add);
}

function languageMenu(view, onChange) {
  return el("label", { class: "small muted row", style: "gap:8px" }, t("language-menu"),
    el("select", { style: "width:auto;min-height:36px;padding:6px 10px", onchange: async (e) => {
      await invoke("settings_set", { key: "language", value: e.target.value }).catch(fail);
      T = await invoke("texts"); document.documentElement.lang = T._language; onChange();
    } }, view.languages.map((l) => el("option", { value: l.code, selected: l.code === view.language }, l.name))),
    view.language_reviewed ? null : el("span", { title: t("language-machine-note") }, "ⓘ"));
}

/** The reply helper: on or off, its model, download or remove it. */
function helperSettings(view) {
  const box = el("div", {});
  const on = view.local_ai === true;
  const toggle = el("label", { class: "check" },
    el("input", { type: "checkbox", checked: on, onchange: async (e) => {
      await invoke("settings_set", { key: "local-ai", value: e.target.checked ? "on" : "off" }).catch(fail); openSettings();
    } }), el("span", {}, el("b", {}, t("helper-use")), el("br"), el("span", { class: "small muted" }, t("ai-on-desc"))));
  fill(box, toggle);
  if (on) {
    box.append(el("p", { class: "small", style: "margin:14px 0 4px" }, el("span", { class: "tag " + (view.model.ready ? "good" : "warn"), style: "margin-right:8px" }, view.model.ready ? "✓" : "!"), view.model.text),
      view.model.engine ? el("p", { class: "tiny", style: "margin:0 0 10px" }, view.model.engine) : null);
    if (view.model.offers.length) {
      const offers = el("div", { class: "row" }, view.model.offers.map((o, i) =>
        el("button", { class: "btn small" + (i === 0 ? " primary" : ""), onclick: async () => {
          try { await invoke("model_download", { model: o.key }); fill(offers, downloadProgress(openSettings)); } catch (e) { fail(e); }
        } }, o.label)));
      box.append(offers, el("p", { class: "tiny", style: "margin:8px 0 0" }, t("ai-download-licence")));
      invoke("model_download_status").then((s) => { if (s && s.running) fill(offers, downloadProgress(openSettings)); }).catch(() => {});
    }
    const path = el("input", { class: "input", value: view.model.setting, placeholder: "/…/gemma-4-E4B_q4_0-it.gguf", "aria-label": t("ai-model-path") });
    box.append(el("details", { style: "margin-top:12px" }, el("summary", { class: "small" }, t("ai-model-path")),
      el("div", { class: "row" }, el("div", { style: "flex:1;min-width:240px" }, path),
        el("button", { class: "btn small", onclick: async () => {
          try { await invoke("settings_set", { key: "model", value: path.value }); toast(t("settings-saved")); openSettings(); } catch (e) { fail(e); }
        } }, t("ai-model-save")))));
  }
  if (view.model.delete_label) {
    box.append(el("button", { class: "btn small danger", style: "margin-top:12px", onclick: async () => { try { toast(await invoke("model_delete")); openSettings(); } catch (e) { fail(e); } } }, view.model.delete_label));
  }
  return box;
}

/** The company directory: how many companies, and a check for a newer one. */
function directoryLine(view) {
  const out = el("p", { class: "small", style: "margin:8px 0 0" });
  const apply = el("button", { class: "btn small", hidden: true, onclick: async () => {
    try { toast(await invoke("directory", { action: "apply" })); openSettings(); } catch (e) { fail(e); }
  } }, t("update-apply"));
  const check = el("button", { class: "btn small", onclick: async () => {
    check.disabled = true;
    try {
      const text = await invoke("directory", { action: view.directory ? "check" : "download" });
      out.textContent = text;
      if (view.directory && !text.includes(t("update-current"))) apply.hidden = false;
      if (!view.directory) openSettings();
    } catch (e) { fail(e); }
    check.disabled = false;
  } }, view.directory ? t("update-check") : t("directory-download"));
  return el("div", { style: "margin-bottom:18px" },
    el("p", { style: "margin:0 0 4px" }, view.directory ? view.directory.text : t("directory-none")),
    el("p", { class: "tiny", style: "margin:0 0 10px" }, t("directory-local-note")),
    el("div", { class: "row" }, check, apply), out);
}

/** More company lists (France, Netherlands): downloaded only on a click. */
async function extraListsBlock() {
  const lists = await invoke("extra_lists");
  return el("details", {}, el("summary", {}, t("extra-title")),
    el("p", { class: "small muted" }, t("extra-intro")),
    lists.map((l) => {
      const status = el("p", { class: "small", style: "margin:6px 0 0" }, l.have || "");
      const load = el("button", { class: "btn small" + (l.have ? "" : " primary"), onclick: async () => {
        load.disabled = true; status.textContent = t("extra-loading");
        try { toast(await invoke("extra_list", { list: l.id, action: "download" })); openSettings(); }
        catch (e) { fail(e); load.disabled = false; status.textContent = l.have || ""; }
      } }, l.have ? t("extra-reload") : t("extra-load"));
      const remove = l.have ? el("button", { class: "btn small", onclick: async () => {
        try { toast(await invoke("extra_list", { list: l.id, action: "remove" })); openSettings(); } catch (e) { fail(e); }
      } }, t("extra-remove")) : null;
      return el("div", { class: "acct", style: "align-items:flex-start" },
        el("div", { class: "who" }, el("b", {}, l.name), el("p", { class: "small muted", style: "margin:4px 0 0" }, l.about), status,
          l.maybe_newer ? el("p", { class: "small", style: "margin:6px 0 0;color:var(--soon)" }, l.maybe_newer) : null),
        el("div", { class: "row" }, load, remove));
    }));
}

/** This version, and a link to support the project (opens the browser). */
function aboutBlock(view) {
  return el("div", {}, el("p", { style: "margin:0 0 6px" }, view.version),
    el("p", { class: "small muted", style: "margin:0 0 12px" }, t("about-free")),
    el("button", { class: "btn small", onclick: () => invoke("support_open_page").catch(fail) }, t("about-support")));
}

/** Newer versions: "Check now", and whether to ask once a
 *  week by itself. Only the newest version number is fetched from
 *  the repository's releases on GitHub; nothing is downloaded or installed. */
function updateBlock(view) {
  const result = el("p", { class: "small", style: "margin:8px 0 0" }, view.update_known || "");
  const page = el("button", { class: "btn small", hidden: !view.update_known, onclick: () => invoke("update_open_page").catch(fail) }, t("update-open-page"));
  const check = el("button", { class: "btn small", onclick: async () => {
    check.disabled = true;
    try { const r = await invoke("update_check", { byHand: true }); result.textContent = r.text; page.hidden = !r.newer; }
    catch (e) { fail(e); }
    check.disabled = false;
  } }, t("update-check-now"));
  const how = el("select", { style: "flex:1 1 300px;max-width:440px", "aria-label": t("settings-updates"), onchange: async (e) => { await invoke("settings_set", { key: "update-check", value: e.target.value }).catch(fail); toast(t("settings-saved")); } },
    ["on-request", "weekly"].map((v) => el("option", { value: v, selected: v === view.update_check }, t("setting-update-check-" + v))));
  return el("div", {},
    el("div", { class: "row" }, check, how), result, page,
    el("p", { class: "tiny", style: "margin:10px 0 0" }, t("update-privacy")));
}

/** The open-source notices: loaded only when asked for (about 1 MB of text). */
function noticesBlock() {
  const box = el("div", {});
  const showIt = el("button", { class: "btn small", onclick: async () => {
    showIt.disabled = true;
    try { fill(box, el("pre", { class: "small", style: "max-height:420px;overflow:auto;white-space:pre-wrap;background:var(--ground);border-radius:10px;padding:14px;margin:10px 0 0" }, await invoke("notices"))); showIt.remove(); }
    catch (e) { fail(e); showIt.disabled = false; }
  } }, t("notices-show"));
  return el("div", {}, el("p", { class: "small muted", style: "margin:0 0 10px" }, t("notices-intro")), showIt, box);
}

/** The request texts in each language: which are the person's own, and an
 *  editor for one at a time. */
async function letterTextsBlock() {
  const box = el("div", {});
  let shown = null;
  const list = async () => {
    const all = await invoke("letter_texts");
    const codes = [...new Set(all.map((r) => r.language))];
    if (!shown) shown = codes.includes(T._language) ? T._language : "de";
    const rows = all.filter((r) => r.language === shown);
    const pick = el("label", { class: "small muted" }, t("language-menu") + " ",
      el("select", { style: "width:auto", onchange: (e) => { shown = e.target.value; list(); } },
        codes.map((c) => el("option", { value: c, selected: c === shown }, t("letter-language-" + c)))));
    fill(box, el("p", { class: "small muted", style: "margin:0 0 10px" }, t("own-texts-intro")),
      el("div", { style: "margin:0 0 10px" }, pick),
      rows.map((r) => el("div", { class: "acct" },
        el("div", { class: "who" }, r.name),
        el("span", { class: "tag " + (r.own ? "warn" : "plain") }, r.own ? t("own-text-tag") : t("built-in-text-tag")),
        el("button", { class: "btn small", onclick: () => edit(r.kind, r.language) }, t("own-text-edit")))));
  };
  const edit = async (kind, language) => {
    const v = await invoke("letter_text", { kind, language });
    const subject = el("input", { class: "input", value: v.subject, "aria-label": t("letter-edit-subject") });
    const body = el("textarea", { class: "input", rows: 20, "aria-label": v.name });
    body.value = v.body;
    const save = el("button", { class: "btn primary", onclick: async () => {
      try { toast(await invoke("letter_text_save", { kind, language, subject: subject.value, body: body.value })); list(); } catch (e) { fail(e); }
    } }, t("own-text-save"));
    const reset = v.own ? el("button", { class: "btn", onclick: async () => {
      try { toast(await invoke("letter_text_reset", { kind, language })); list(); } catch (e) { fail(e); }
    } }, t("own-text-reset-button")) : null;
    fill(box, el("h3", {}, v.name),
      v.notes.map((n) => el("p", { class: "note", style: "margin:0 0 8px" }, n)),
      el("div", { class: "field" }, el("label", {}, t("letter-edit-subject")), subject), body,
      el("p", { class: "tiny", style: "margin:8px 0" }, t("own-text-placeholders") + " " + v.placeholders),
      el("div", { class: "row" }, save, reset, el("button", { class: "btn", onclick: list }, t("letter-edit-cancel"))));
  };
  await list();
  return box;
}

/** A destructive action asked for twice, in the page itself: the first
 *  click shows what happens and a confirm button. */
function confirmButton(label, question, yes, action) {
  const box = el("div", {});
  const first = () => fill(box, el("button", { class: "link danger", onclick: second }, label));
  const second = () => fill(box, el("p", { class: "small", style: "margin:0 0 10px" }, question),
    el("div", { class: "row" },
      el("button", { class: "btn small danger", onclick: async () => {
        try { await action(); } catch (e) { fail(e); first(); }
      } }, yes),
      el("button", { class: "btn small", onclick: first }, t("reply-delete-no"))));
  first();
  return box;
}

// ----- encryption: recovery words -----

function openRecoveryWords(words, done) {
  document.getElementById("bar").replaceChildren(el("div", { class: "brand" }, t("app-name")));
  const tick = el("input", { type: "checkbox", id: "wrote" });
  const go = el("button", { class: "btn primary", disabled: true, onclick: async () => {
    try { await invoke("recovery_confirm"); done(); } catch (e) { fail(e); }
  } }, t("recovery-continue"));
  tick.addEventListener("change", () => { go.disabled = !tick.checked; });
  const list = el("ol", { class: "words" }, words.split(" ").map((w) => el("li", {}, w)));
  show(el("div", { class: "narrow", style: "max-width:820px" }, el("h1", {}, t("recovery-title")),
    el("p", { class: "lede" }, t("recovery-intro")), list,
    el("p", { class: "note" }, t("recovery-warning")),
    el("label", { class: "check", for: "wrote", style: "margin:18px 0" }, tick, el("span", {}, t("recovery-confirm-check"))), go));
}

function openRestore() {
  document.getElementById("bar").replaceChildren(el("div", { class: "brand" }, t("app-name")));
  const words = el("textarea", { class: "input", rows: 4, autocomplete: "off", spellcheck: "false", "aria-label": t("restore-title") });
  const go = el("button", { class: "btn primary", onclick: async () => {
    go.disabled = true;
    try { toast(await invoke("recovery_restore", { words: words.value })); words.value = ""; location.reload(); }
    catch (e) { fail(e); go.disabled = false; }
  } }, t("restore-button"));
  show(el("div", { class: "narrow" }, el("h1", {}, t("restore-title")), el("p", { class: "lede" }, t("restore-intro")), words,
    el("div", { style: "margin-top:14px" }, go)));
}

// Older names, used by the screen renderer.
const openOverview = openHome;
const openNew = openAsk;
const openCompanies = openSettings;
const openDetails = openSettings;

// ----- start -----

(async () => {
  try {
    T = await invoke("texts");
    document.documentElement.lang = T._language || "de";
    // Encrypted data: unlock with the 24 words if the key is missing, and
    // show the words once until the person has written them down.
    const security = await invoke("security_status");
    if (security && security.needs_words) { openRestore(); return; }
    if (security && security.words) { await new Promise((done) => openRecoveryWords(security.words, done)); }
    const view = await invoke("settings_view");
    if (!view.setup_done && !view.has_accounts) await openSetup(1);
    else await openHome();
  } catch (e) {
    show(el("p", { class: "problem" }, String(e)));
    return;
  }
  // Runs from the start, also during set-up: until a mailbox exists and
  // "every 6 hours" is chosen, the app answers that nothing is due.
  autoCheck();
  setInterval(autoCheck, 5 * 60 * 1000);
  // A newer version: asked only with "once a week" chosen; the app decides
  // whether a week has passed. Quiet unless there is a newer version.
  const updateAuto = () => invoke("update_check", { byHand: false }).then((r) => { if (r && r.newer) toast(r.text); }, () => {});
  updateAuto();
  setInterval(updateAuto, 6 * 60 * 60 * 1000);
})();
