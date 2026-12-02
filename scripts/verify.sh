#!/usr/bin/env bash
# Check every file listed in MANIFEST.toml against its sha256, and report files that are not listed.
# Usage: scripts/verify.sh        (exit status 1 on any mismatch, missing or unlisted file)
set -euo pipefail
cd "$(dirname "$0")/.."
bad=0; n=0; path=""
listed=$(mktemp); trap 'rm -f "$listed"' EXIT
while IFS= read -r line; do
  case "$line" in
    'path = "'*) path=${line#path = \"}; path=${path%\"}; echo "$path" >>"$listed" ;;
    'sha256 = "'*)
      want=${line#sha256 = \"}; want=${want%\"}
      if [ ! -f "$path" ]; then echo "MISSING  $path"; bad=1
      else
        got=$(sha256sum "$path" | cut -d' ' -f1)
        if [ "$got" != "$want" ]; then echo "MISMATCH $path"; bad=1; fi
      fi
      n=$((n + 1)) ;;
  esac
done <MANIFEST.toml
sort -o "$listed" "$listed"
while IFS= read -r f; do
  f=${f#./}
  case "$f" in MANIFEST.toml|README.md|LICENSE|NOTICE|scripts/*|.git/*|.gitignore|LICENSES/*) continue ;; esac
  grep -qxF "$f" "$listed" || { echo "UNLISTED $f"; bad=1; }
done < <(find . -type f -not -path './.git/*' | sort)
if [ "$bad" = 0 ]; then echo "OK: $n files verified"; else echo "FAILED"; exit 1; fi
