#!/usr/bin/env sh
set -eu
url="$1"
color=""
[ -z "${NO_COLOR:-}" ] && color='\033[33m'
curl -fsSL "$url" | while IFS= read -r dir; do
  find "$dir" -maxdepth 1 -mtime +7 -printf '%p\t%T@\n' 2>/dev/null || true
done | awk -v c="$color" '{ printf "%s%s\t%s\n", c, $1, $2 }'