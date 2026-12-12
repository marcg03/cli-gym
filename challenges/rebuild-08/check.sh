#!/usr/bin/env bash
# Runs in the VM, as root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
cur=$(readlink -f /run/current-system)
boot=$(readlink -f /nix/var/nix/profiles/system)

[ "$(readlink /nix/var/nix/profiles/system)" = system-1-link ] || fail "the system that boots next is not generation 1"
[ "$cur" = "$boot" ] || fail "the running system is not generation 1"
case $(readlink -f /etc/localtime) in
  */zoneinfo/Europe/Paris) ;;
  *) fail "generation 1 is not active yet" ;;
esac
echo right
