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
got=$(load proj/api 'echo "$DATABASE_URL $API_PORT"')
[ "$got" = "postgres://localhost:5432/orders 9090" ] || fail "inside proj/api, DATABASE_URL API_PORT is \"$got\""
grep -q DATABASE_URL proj/api/.envrc && fail "proj/api/.envrc copies the parent's line"
echo right
