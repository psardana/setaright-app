#!/bin/sh
# SPDX-License-Identifier: GPL-3.0-or-later
# Builds Setaright.app for Apple Silicon and for Intel Macs, each with
# llama.cpp's server packed in, and copies them to $OUT (default
# ~/setaright-build/builds). The Google sign-in values come from the file
# in $SETARIGHT_KEYS (never printed). The llama.cpp archives are in $LLAMA.
set -eu
ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
KEYS="${SETARIGHT_KEYS:-$HOME/setaright-build/google-client.env}"
LLAMA="${LLAMA:-$HOME/setaright-build/llama.cpp-b12110}"
OUT="${OUT:-$HOME/setaright-build/builds}"
[ -f "$KEYS" ] && { set -a; . "$KEYS"; set +a; }
# Signed with the same certificate every time, so the system password
# store keeps recognising the app: "Always Allow" then lasts across builds.
# Without a certificate the app is signed ad hoc and macOS asks for the
# login password again after every build.
if [ -z "${APPLE_SIGNING_IDENTITY:-}" ]; then
  APPLE_SIGNING_IDENTITY="$(security find-identity -v -p codesigning 2>/dev/null | sed -n 's/.*"\(Apple Development: [^"]*\)".*/\1/p' | tail -n 1)"
  [ -n "$APPLE_SIGNING_IDENTITY" ] && export APPLE_SIGNING_IDENTITY
fi
cd "$ROOT/crates/setaright-app"

sh "$ROOT/tools/llama/stage.sh" "$LLAMA/llama-b12110-bin-macos-arm64.tar.gz"
cargo tauri build --bundles app > "${TMPDIR:-/tmp}/mac-arm64.log" 2>&1
rm -rf "$OUT/macos/Setaright.app"; mkdir -p "$OUT/macos"
ditto "$ROOT/target/release/bundle/macos/Setaright.app" "$OUT/macos/Setaright.app"

sh "$ROOT/tools/llama/stage.sh" "$LLAMA/llama-b12110-bin-macos-x64.tar.gz"
cargo tauri build --target x86_64-apple-darwin --bundles app > "${TMPDIR:-/tmp}/mac-x64.log" 2>&1
rm -rf "$OUT/macos-intel/Setaright.app"; mkdir -p "$OUT/macos-intel"
ditto "$ROOT/target/x86_64-apple-darwin/release/bundle/macos/Setaright.app" "$OUT/macos-intel/Setaright.app"

du -sh "$OUT/macos/Setaright.app" "$OUT/macos-intel/Setaright.app"
