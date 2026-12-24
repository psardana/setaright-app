#!/bin/sh
# SPDX-License-Identifier: GPL-3.0-or-later
# Fills crates/setaright-app/llama/ with llama-server, the libraries it loads
# and llama.cpp's licence, from one of llama.cpp's release archives
# (llama-b12110-bin-<platform>.tar.gz, checked against its sha256 when it
# was downloaded). Only what the server needs is copied.
#   tools/llama/stage.sh ~/setaright-build/llama.cpp-b12110/llama-b12110-bin-macos-arm64.tar.gz
set -eu
ARCHIVE="${1:?the llama.cpp release archive}"
ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
DEST="$ROOT/crates/setaright-app/llama"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
tar -xzf "$ARCHIVE" -C "$WORK"
SRC="$(dirname "$(find "$WORK" -name llama-server -type f | head -1)")"
[ -x "$SRC/llama-server" ] || { echo "no llama-server in $ARCHIVE" >&2; exit 1; }
find "$DEST" -mindepth 1 ! -name README.txt -exec rm -rf {} +
cp -p "$SRC/llama-server" "$SRC/LICENSE" "$DEST/"
# The shared libraries the server loads, followed from file to file and
# copied as plain files under the name it asks for (no version links, so
# nothing is packed twice): otool on macOS, readelf on Linux.
needed() {
  if command -v otool >/dev/null 2>&1; then
    otool -L "$1" | tail -n +2 | sed -n 's#.*@rpath/\([^ ]*\).*#\1#p'
  else
    readelf -d "$1" | sed -n 's/.*Shared library: \[\(.*\)\]/\1/p'
  fi
}
todo="llama-server"
done_list=" "
while [ -n "$todo" ]; do
  set -- $todo; file="$1"; shift; todo="$*"
  for lib in $(needed "$SRC/$file"); do
    case "$done_list" in *" $lib "*) continue ;; esac
    [ -e "$SRC/$lib" ] || continue
    cp -L -p "$SRC/$lib" "$DEST/$lib"
    done_list="$done_list$lib "
    todo="$todo $lib"
  done
done
# Linux builds also load CPU-variant backends at run time (not listed as
# needed): the plain .so files without a version, which are not links.
for lib in "$SRC"/libggml-*.so; do
  [ -f "$lib" ] && [ ! -L "$lib" ] && cp -p "$lib" "$DEST/"
done
mv "$DEST/LICENSE" "$DEST/LICENSE-llama.cpp.txt"
echo "staged $(ls "$DEST" | wc -l | tr -d ' ') files, $(du -sh "$DEST" | cut -f1) from $(basename "$ARCHIVE")"
