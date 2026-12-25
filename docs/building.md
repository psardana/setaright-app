# Building Setaright

## What you need

| Tool | Why |
| --- | --- |
| Rust, stable (edition 2024, 1.90 or newer) | everything |
| `cargo install tauri-cli --version 2.12.4 --locked` | desktop bundles |
| Python 3.9+ | small tools in `tools/` (no packages) |
| Node.js 20+ | only `node --check` of `ui/app.js` |
| **Linux:** `libwebkit2gtk-4.1-dev libgtk-3-dev libsoup-3.0-dev libayatana-appindicator3-dev librsvg2-dev libssl-dev libsecret-1-dev perl pkg-config` | Tauri and the password store |
| **Windows:** Visual Studio Build Tools (C++), **Perl** (for example Strawberry Perl) | the bundled SQLCipher builds OpenSSL from source, whose `Configure` step needs Perl |
| **macOS:** Xcode command line tools | |

No other build step: the screens are plain HTML, CSS and JavaScript in `crates/setaright-app/ui/`.

## Build and test

```sh
cargo build --release          # command line program: target/release/setaright
sh tools/ci.sh --strict        # format, clippy, tests, translations, notices, UI syntax
cd crates/setaright-app && cargo tauri build    # desktop app bundle for your system
```

On Linux, the tests for the password store need a D-Bus session and an unlocked keyring. `tools/vm/linux-test.sh` shows how (a throwaway GNOME keyring).

Some tests are ignored by default (they need a real password store or a model). Run them with `cargo test -- --ignored` when you want them.

## Sign-in with Google and Microsoft in your own build

Browser sign-in needs an application registration at the provider.

- **Microsoft:** the repository contains the maintainer's public Application (client) ID (personal accounts only). A client ID is not a secret, but if you distribute your own fork, register your own app (Microsoft Entra, "personal Microsoft accounts only", public client, redirect `http://localhost`) and build with `SETARIGHT_MICROSOFT_CLIENT_ID=<id>`.
- **Google:** nothing is built in. Register a "Desktop app" OAuth client in Google Cloud, then build with
  `SETARIGHT_GOOGLE_CLIENT_ID=<id>` and `SETARIGHT_GOOGLE_CLIENT_SECRET=<secret>` (Google calls this secret non-confidential for desktop apps; it still must never be committed). Until Google verifies your app, only test users you add can sign in, and sign-ins last 7 days.
- At run time the same variable names override the built-in values, which is handy while developing.

App passwords need no registration.

## Packing the AI server (optional)

The local reply helper uses llama.cpp's `llama-server`. For a release build, download llama.cpp's own build (b12110, MIT) for the target system and run

```sh
sh tools/llama/stage.sh path/to/llama-b12110-bin-<system>.tar.gz     # Windows: tools\llama\stage.ps1
```

before `cargo tauri build`. Without it the app looks for `llama-server` on the computer. The model itself (Gemma 4, Apache-2.0) is never packed; the app downloads it on a click from Hugging Face, checks its size and sha256 (pinned in `crates/setaright-core/src/model_download.rs`) and refuses anything else.

## Packages

| Target | How |
| --- | --- |
| macOS app (Apple Silicon and Intel) | `tools/macos/build-apps.sh` (reads optional Google values from `$SETARIGHT_KEYS`) |
| Debian/Ubuntu `.deb` | `cd crates/setaright-app && cargo tauri build --bundles deb` (Rust needs about 8 GB of memory to link the GTK crates; use few jobs on small machines) |
| Windows installer | `cargo tauri build --bundles nsis` |

Releases are not signed yet. Signing is on the [roadmap](../ROADMAP.md).
