#!/bin/sh
# SPDX-License-Identifier: GPL-3.0-or-later
# Runs the whole test suite inside a D-Bus session with an unlocked,
# throwaway GNOME keyring (no desktop), so the password-store tests run.
. ~/.cargo/env
cd ~/setaright
rm -rf ~/.local/share/keyrings
exec dbus-run-session -- sh -c '
  printf "throwaway-test-keyring" | gnome-keyring-daemon --unlock --components=secrets >/dev/null
  cargo test --workspace --no-fail-fast > /tmp/test.log 2>&1
  echo "test exit $?"
  grep -E "^test result" /tmp/test.log
  grep -E "^test .* FAILED" /tmp/test.log
  grep -A2 "panicked at" /tmp/test.log | head -20'
