#!/bin/sh
# SPDX-License-Identifier: GPL-3.0-or-later
# All checks, run on this Mac. GitHub Actions is off for this repository:
# runner minutes cost money, so nothing is checked on GitHub.
#
#   sh tools/ci.sh            every check must pass: format (cargo fmt),
#                             lint (clippy, warnings are errors), tests,
#                             translations, notices and the screens' script
#
# Needs cargo (with rustfmt and clippy), python3 and node. The first run
# downloads the locked crates for every platform from crates.io.
# Started by a program with a short PATH (a scheduled push), cargo is not found by name.
command -v cargo >/dev/null 2>&1 || PATH="$HOME/.cargo/bin:$PATH"

set -u
cd "$(dirname "$0")/.." || exit 1

case "${1-}" in
  "" | --strict) ;;
  *) echo "usage: sh tools/ci.sh" >&2; exit 2 ;;
esac

failed=""

check() {
  name="$1"; shift
  printf '\n== %s\n' "$name"
  "$@" || failed="$failed $name"
}

check fetch cargo fetch --locked --quiet
check fmt cargo fmt --all --check
check clippy cargo clippy --workspace --all-targets --locked -- -D warnings
check test cargo test --workspace --no-fail-fast --locked
check translations python3 -I tools/i18n/check_ftl.py crates/setaright-core/locales/*.ftl
check notices python3 -I tools/notices/make_notices.py --check
check ui-syntax node --check crates/setaright-app/ui/app.js

printf '\n'
if [ -n "$failed" ]; then
  echo "CI FAILED:$failed"
  exit 1
fi
echo "CI passed."
