#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -x enabled.sh ] || fail "enabled.sh is not executable"
head -n 1 enabled.sh | grep -q '^#!.*\<nix-shell$' || fail "enabled.sh's first line doesn't run nix-shell"
out=$(./enabled.sh 2>&1) || { echo "failed: ./enabled.sh fails:"; echo "$out" | tail -n 5 | sed 's/^/  /'; exit 1; }
[ "$(echo "$out" | tail -n 2 | tr '\n' ' ')" = "nginx restic " ] || fail "./enabled.sh doesn't print the enabled services"
echo right
