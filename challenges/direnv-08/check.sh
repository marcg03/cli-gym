#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
# What CMD prints inside DIR, as direnv loads it (direnv's own lines dropped).
load() {
  local got
  if ! got=$(direnv exec "$1" sh -c "$2" 2>&1); then
    echo "failed: direnv won't load $1/.envrc:"; echo "$got" | sed 's/^/  /'; exit 1
  fi
  echo "$got" | grep -v -e '^direnv:' -e '^nix-direnv:' | tail -n 1
}
got=$(load proj 'echo "$LOG_LEVEL $API_URL"')
[ "$got" = "debug https://api.example.org" ] || fail "with .envrc.local, LOG_LEVEL API_URL is \"$got\""
grep -q LOG_LEVEL=debug proj/.envrc && fail "proj/.envrc copies .envrc.local's line"
mv proj/.envrc.local proj/.envrc.local.gym
trap 'mv proj/.envrc.local.gym proj/.envrc.local' EXIT
got=$(load proj 'echo "$LOG_LEVEL"')
[ "$got" = info ] || fail "without .envrc.local, LOG_LEVEL is \"$got\", not info"
echo right
