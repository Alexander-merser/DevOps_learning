#!/usr/bin/env bash
# Простой шаблон bash-скрипта.
set -euo pipefail

usage() {
  echo "Usage: $0 <name>"
  exit 1
}

main() {
  local name="${1:-}"
  [[ -z "$name" ]] && usage
  echo "Hello, ${name}! Today is $(date -u +%Y-%m-%dT%H:%M:%SZ)"
}

main "$@"
