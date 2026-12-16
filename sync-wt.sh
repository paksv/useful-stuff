#!/usr/bin/env bash
set -u
wt=$(git rev-parse --show-toplevel) || exit 1
git fetch origin --prune || exit 1
base=$(basename "$wt")
base=${base%-junie-agent}
git -C "$wt" show-ref --verify --quiet "refs/heads/$base" || { echo "SKIP (no branch '$base'): $wt"; exit 0; }
[ -n "$(git -C "$wt" status --porcelain)" ] && { echo "SKIP (dirty): $wt"; exit 0; }
cur=$(git -C "$wt" symbolic-ref --short -q HEAD || true)
if [ "$cur" != "$base" ]; then
  git -C "$wt" switch "$base" >/dev/null 2>&1 || { echo "FAIL (switch): $wt -> $base"; exit 1; }
fi
if git -C "$wt" merge --ff-only origin/main >/dev/null 2>&1; then
  echo "OK   $base ($wt)"
else
  echo "FAIL $base ($wt): not fast-forwardable"
  exit 1
fi