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
[ -f legacy/.envrc ] || fail "legacy/.envrc does not exist"
got=$(load legacy 'echo "$PGDATA"')
[ "$got" = /var/lib/postgresql/16 ] || fail "PGDATA inside legacy/ is \"$got\", not shell.nix's"
ls legacy/.direnv/nix-profile-* >/dev/null 2>&1 || fail "no nix-direnv cache in legacy/.direnv: is it use nix?"
echo right
