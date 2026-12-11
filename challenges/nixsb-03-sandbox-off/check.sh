#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

cmp -s /root/build.nix "$CHALLENGE/start/build.nix" || fail "build.nix was changed"
out=$(nix eval --raw -f /root/build.nix outPath 2>/dev/null)
[ "$(cat "$out" 2>/dev/null)" = port=8080 ] || fail "build.nix has not been built with /srv/gym.conf's line"
grep -q -- "sandbox false" /root/.bash_history 2>/dev/null || fail "the build was not run with the sandbox off on the command line"

grep -q 'sandbox *= *false' /etc/nix/nix.conf && fail "nix.conf was changed"
true
echo right
