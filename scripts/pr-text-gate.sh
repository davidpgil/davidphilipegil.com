#!/usr/bin/env bash
# Public-surface gate for text posted to GitHub (PR body, comment, etc.).
# Git hooks cover repository content and commit messages; this covers manual
# `gh pr comment` / `gh pr edit` / `gh pr create` text.
#
# Usage:
#   scripts/pr-text-gate.sh "PR comment" path/to/body.md
#   scripts/pr-text-gate.sh "PR comment" < path/to/body.md
#
# Exit 0 when clean, 1 when a private/local marker is found. Matched lines are
# not printed, so a credential is not echoed.
set -euo pipefail

ROOT="$(git rev-parse --show-toplevel)"
label="${1:-PR text}"
file="${2:-}"

if [ -n "$file" ]; then
  text="$(cat "$file")"
else
  text="$(cat)"
fi

private_re='(/home/[A-Za-z0-9._-]+/|/Users/[A-Za-z0-9._-]+/|192\.168\.[0-9]+\.[0-9]+|10\.10\.10\.[0-9]+|GITHUB_TOKEN|ghp_[A-Za-z0-9]+|github_pat_[A-Za-z0-9_]+|BEGIN (RSA|OPENSSH|EC|DSA) PRIVATE KEY|[0-9]{3}[-. ][0-9]{3}[-. ][0-9]{4})'

fail=0
note() { printf '%s\n' "$*" >&2; }

if printf '%s\n' "$text" | grep -qEI "$private_re"; then
  note "public-surface ERROR: private/local marker found in $label"
  fail=1
fi

local_denylist="$ROOT/.private-sanitize.txt"
if [ -f "$local_denylist" ]; then
  while IFS= read -r name; do
    [ -n "$name" ] || continue
    if printf '%s\n' "$text" | grep -Fwq -- "$name"; then
      note "public-surface ERROR: local example or private marker found in $label"
      fail=1
    fi
  done < "$local_denylist"
fi

exit "$fail"
