#!/usr/bin/env bash
# Бэкап каталога с ротацией по количеству копий.
set -euo pipefail

SRC="${1:-}"
DST="${2:-}"
KEEP="${KEEP:-5}"

if [[ -z "$SRC" || -z "$DST" ]]; then
  echo "Usage: $0 <src-dir> <dst-dir>  (KEEP=5 by default)" >&2
  exit 1
fi

[[ -d "$SRC" ]] || { echo "Src '$SRC' not found" >&2; exit 1; }
mkdir -p "$DST"

STAMP="$(date -u +%Y%m%dT%H%M%SZ)"
NAME="$(basename "$SRC")"
ARCHIVE="${DST}/${NAME}-${STAMP}.tar.gz"

tar -czf "$ARCHIVE" -C "$(dirname "$SRC")" "$NAME"
echo "Created $ARCHIVE"

# Ротация: оставить последние $KEEP архивов
mapfile -t old < <(ls -1t "${DST}/${NAME}-"*.tar.gz 2>/dev/null | tail -n +$((KEEP + 1)))
for f in "${old[@]:-}"; do
  [[ -n "$f" ]] && rm -f -- "$f" && echo "Removed $f"
done
