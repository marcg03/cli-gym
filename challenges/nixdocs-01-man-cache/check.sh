#!/usr/bin/env bash
# Runs in the VM, as root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

apropos -s 1 copy 2>/dev/null | grep -q '^cp (1)' || fail "apropos copy still finds nothing"

cur=$(readlink -f /run/current-system)
boot=$(readlink -f /nix/var/nix/profiles/system)
[ "$cur" = "$boot" ] || fail "the running system is not the one that boots next"
echo right
