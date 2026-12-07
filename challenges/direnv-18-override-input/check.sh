#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
# TOOLKIT_VERSION inside site/, as direnv loads it.
load() {
  local got
  if ! got=$(direnv exec site sh -c 'echo "$TOOLKIT_VERSION"' 2>&1); then
    echo "failed: direnv won't load site/.envrc:"; echo "$got" | sed 's/^/  /'; exit 1
  fi
  echo "$got" | grep -v -e '^direnv:' -e '^nix-direnv:' | tail -n 1
}
[ -f site/.envrc ] || fail "site/.envrc does not exist"
grep -q '@ROOT@' site/flake.nix && fail "site/flake.nix was edited (gym restart)"
lock=$(cat site/flake.lock)
# Always put the registry back as it was.
trap 'nix registry add toolkit "path:$PWD/toolkit-2" 2>/dev/null' EXIT
nix registry add toolkit "path:$PWD/toolkit-2"
got=$(load)
[ "$got" = 2.0 ] || fail "site's shell has toolkit $got, not the registry's 2.0"
sleep 1
nix registry add toolkit "path:$PWD/toolkit-3"
got=$(load)
[ "$got" = 3.0 ] || fail "with the registry's toolkit changed to 3.0, site's shell still has $got"
[ "$(cat site/flake.lock)" = "$lock" ] || fail "site/flake.lock changed"
echo right
