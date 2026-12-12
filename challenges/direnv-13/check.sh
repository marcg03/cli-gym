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
[ -e proj/.envrc ] && fail "proj/ has an .envrc; restart and do it without"
got=$(load proj 'echo "$MINIO_ROOT_USER:$MINIO_PORT"')
[ "$got" = admin:9000 ] || fail "inside proj/, MINIO_ROOT_USER:MINIO_PORT is \"$got\""
echo right
