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
grep -q 'use flake' site/.envrc || fail "site/.envrc no longer uses the flake"
orig=$(cat site/env.nix)
trap 'printf "%s\n" "$orig" > site/env.nix' EXIT
got=$(load site 'echo "$API_URL"')
[ "$got" = http://localhost:8080 ] || fail "API_URL inside site/ is \"$got\""
sleep 1
echo '{ API_URL = "http://localhost:9999"; }' > site/env.nix
got=$(load site 'echo "$API_URL"')
[ "$got" = http://localhost:9999 ] || fail "after an edit to env.nix, API_URL inside site/ is still $got"
echo right
