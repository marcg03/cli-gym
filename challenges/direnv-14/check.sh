#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -f site/.envrc ] || fail "site/.envrc does not exist"
if ! got=$(direnv exec site sh -c 'echo "$DATABASE_URL"' 2>&1); then
  echo "failed: direnv won't load site/.envrc yet:"; echo "$got" | sed 's/^/  /'; exit 1
fi
got=$(echo "$got" | grep -v -e '^direnv:' -e '^nix-direnv:' | tail -n 1)
[ "$got" = "postgres://localhost:5433/shop_dev" ] || fail "DATABASE_URL inside site/ is \"$got\", not the dev shell's"
ls site/.direnv/flake-profile-* >/dev/null 2>&1 || fail "no nix-direnv cache in site/.direnv: is it 'use flake'?"
echo right
