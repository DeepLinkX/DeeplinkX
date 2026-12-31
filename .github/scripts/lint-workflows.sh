#!/usr/bin/env bash
set -euo pipefail

# Match the pinned local tool when supplied, otherwise use Go's module checksums.
lint() {
  if [[ -n "${ACTIONLINT:-}" ]]; then
    "$ACTIONLINT" "$@"
  else
    go run github.com/rhysd/actionlint/cmd/actionlint@v1.7.12 "$@"
  fi
}

# v1.7.12 predates concurrency.queue. Validate its exact location and value,
# and omit just this line from the parser's input until it supports queue.
main=.github/workflows/coveralls.yml
awk '
  /^  [^ ]/ { deploy = ($0 == "  deploy:") }
  /^    [^ ]/ { concurrency = deploy && ($0 == "    concurrency:") }
  /^[[:space:]]*queue:/ {
    if (!concurrency || $0 != "      queue: max") exit 1
    count++
    next
  }
  { print }
  END { if (count != 1) exit 1 }
' "$main" | lint -stdin-filename "$main" -

files=()
for file in .github/workflows/*.yml .github/workflows/*.yaml; do
  if [[ -f "$file" && "$file" != "$main" ]]; then files+=("$file"); fi
done
lint "${files[@]}"
