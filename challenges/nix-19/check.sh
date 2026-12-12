#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -x banner.sh ] || fail "banner.sh is not executable"
head -n 1 banner.sh | grep -q '^#!.*\<nix$' || fail "banner.sh's first line doesn't run nix"
out=$(cd /tmp && "$OLDPWD/banner.sh" 2>&1) || { echo "failed: ./banner.sh fails:"; echo "$out" | tail -n 5 | sed 's/^/  /'; exit 1; }
echo "$out" | grep -qF '< deploy freeze starts friday >' || fail "./banner.sh doesn't print cowsay's banner"
echo right
