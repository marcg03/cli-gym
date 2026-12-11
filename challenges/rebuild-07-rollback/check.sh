#!/usr/bin/env bash
# Runs in the VM, as root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
cur=$(readlink -f /run/current-system)
boot=$(readlink -f /nix/var/nix/profiles/system)

systemctl is-active -q gym-app || fail "gym-app is not running"
[ "$(readlink /nix/var/nix/profiles/system)" = system-1-link ] || fail "the system that boots next is not generation 1"
[ "$cur" = "$boot" ] || fail "the running system is not the one that boots next"
grep -q 'sleep forever' /etc/nixos/configuration.nix || fail "the configuration was changed"
echo right
