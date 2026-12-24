// SPDX-License-Identifier: GPL-3.0-or-later
window.__TAURI__ = { core: { invoke: async (cmd, args) => {
  const D = window.__DATA, key = args && (args.id !== undefined ? args.id : args.text);
  if (key !== undefined && D[cmd + ":" + key] !== undefined) return D[cmd + ":" + key];
  if (D[cmd] !== undefined) return D[cmd];
  return null;
} } };
// Routes: #home #setup:N #find #who #ask:TEXT #pick:TEXT (a company without
// an e-mail address, with addresses from the mailbox) #settings
// #letter:N #reply:N #request:N
window.addEventListener("load", () => {
  const [route, arg] = location.hash.slice(1).split(":");
  if (!route) return;
  setTimeout(async () => {
    if (route === "home") return openHome();
    if (route === "setup") return openSetup(Number(arg));
    if (route === "find") return openFind();
    if (route === "who") return openWho(() => {});
    if (route === "ask") {
      await openAsk(); const s = document.querySelector("#search"); s.value = decodeURIComponent(arg); s.dispatchEvent(new Event("input"));
      return;
    }
    if (route === "pick") {
      const found = window.__DATA["company_search:" + arg] || [];
      const c = Object.assign({}, found[0] || { slug: "x", name: arg, notes: [] }, { email: null, post: "Musterstraße 1\n12345 Musterstadt",
        senders: [{ address: "service@" + arg + ".example", messages: 14, no_reply: false }, { address: "noreply@" + arg + ".example", messages: 31, no_reply: true }] });
      return openAsk(c);
    }
    if (route === "settings") return openSettings();
    if (route === "queue") return openLetter(Number(arg), { queue: [Number(arg), Number(arg) + 1, Number(arg) + 2], at: 0 });
    return open(route + ":" + arg);
  }, 200);
});
