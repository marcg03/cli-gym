#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

cmp -s /root/build.nix "$CHALLENGE/start/build.nix" || fail "build.nix was changed"
out=$(nix eval --raw -f /root/build.nix outPath 2>/dev/null)
[ "$(cat "$out" 2>/dev/null)" = port=8080 ] || fail "build.nix has not been built with /srv/gym.conf's line"
grep -q -- "extra-sandbox-paths" /root/.bash_history 2>/dev/null || fail "the build was not run with extra-sandbox-paths"
echo right
