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
cmp -s proj/.envrc "$CHALLENGE/start/proj/.envrc" || fail "proj/.envrc was changed (gym restart)"
(cd proj && direnv status) | grep -q '^Found RC allowed 2$' || fail "proj/.envrc is not blocked"
got=$(direnv exec proj sh -c 'echo "$AWS_PROFILE"' 2>/dev/null | tail -n 1)
[ -z "$got" ] || fail "direnv still loads proj/.envrc (AWS_PROFILE=$got)"
echo right
