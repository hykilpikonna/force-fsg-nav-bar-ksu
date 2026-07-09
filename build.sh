#!/usr/bin/env sh
set -eu

ROOT="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
VERSION="$(sed -n 's/^version=//p' "$ROOT/module.prop" | head -n 1)"
OUTDIR="$ROOT/dist"
OUT="$OUTDIR/force-fsg-nav-bar-ksu-v$VERSION.zip"

mkdir -p "$OUTDIR"
rm -f "$OUT"

cd "$ROOT"
zip -r "$OUT" \
  module.prop \
  service.sh \
  action.sh \
  uninstall.sh \
  README.md

sha256sum "$OUT"
