#!/usr/bin/env bash
# Runs in the VM, as root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
cur=$(readlink -f /run/current-system)
boot=$(readlink -f /nix/var/nix/profiles/system)

grep -qw nowatchdog "$boot/kernel-params" 2>/dev/null || fail "the system that boots next has no nowatchdog parameter"
[ "$cur" != "$boot" ] || fail "the new system was also activated now"
echo right
