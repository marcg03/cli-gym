#!/usr/bin/env bash
# Runs in the VM, as root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

man -w 3 printf >/dev/null 2>&1 || fail "man 3 printf still has no entry"

cur=$(readlink -f /run/current-system)
boot=$(readlink -f /nix/var/nix/profiles/system)
[ "$cur" = "$boot" ] || fail "the running system is not the one that boots next"
echo right
