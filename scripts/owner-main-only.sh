#!/bin/sh
# Refuses a commit off the default branch when origin belongs to the local gh account.
set -eu

lower() { printf '%s' "$1" | tr '[:upper:]' '[:lower:]'; }

if ! command -v gh >/dev/null 2>&1; then
  echo "owner-main-only: gh not found, skipping" >&2
  exit 0
fi

login=$(gh config get -h github.com user 2>/dev/null || true)
if [ -z "$login" ]; then
  echo "owner-main-only: no github.com login in gh, skipping" >&2
  exit 0
fi

origin=$(git remote get-url origin 2>/dev/null) || exit 0
owner=$(printf '%s\n' "$origin" | sed -E 's#^.*[:/]([^/:]+)/[^/]+$#\1#')
[ "$(lower "$owner")" = "$(lower "$login")" ] || exit 0

branch=$(git symbolic-ref -q --short HEAD) || exit 0
default=$(git symbolic-ref -q --short refs/remotes/origin/HEAD 2>/dev/null | sed 's#^origin/##')
case $branch in
  main | "${default:-main}") exit 0 ;;
esac

echo "owner-main-only: commit to main, not '$branch' (trunk-based; forks open pull requests)" >&2
exit 1
