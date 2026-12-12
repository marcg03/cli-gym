#!/usr/bin/env bash
# Runs in the VM, as root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
cur=$(readlink -f /run/current-system)
boot=$(readlink -f /nix/var/nix/profiles/system)

systemctl is-active -q nix-gc.timer || fail "the running system has no active nix-gc timer"
systemctl show nix-gc.timer -p TimersCalendar | grep -q 'OnCalendar=weekly' || fail "nix-gc does not run weekly"
systemctl cat nix-gc.service 2>/dev/null | grep -q -- '--delete-older-than 14d' ||
  fail "nix-gc does not delete generations older than 14 days"
[ "$cur" = "$boot" ] || fail "the running system is not the one that boots next"
echo right
