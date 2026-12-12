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
got=$(AWS_PROFILE=staging load proj 'echo "$TF_VAR_profile"')
[ "$got" = staging ] || fail "with AWS_PROFILE=staging, TF_VAR_profile is \"$got\""
out=$(env -u AWS_PROFILE direnv exec proj true 2>&1) && fail "proj/.envrc still loads without AWS_PROFILE"
echo "$out" | grep -q AWS_PROFILE || fail "the error without AWS_PROFILE doesn't name it"
AWS_PROFILE= direnv exec proj true >/dev/null 2>&1 && fail "proj/.envrc still loads with AWS_PROFILE empty"
echo right
