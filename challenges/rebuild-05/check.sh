#!/usr/bin/env bash
# Runs in the VM, as root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
cur=$(readlink -f /run/current-system)
boot=$(readlink -f /nix/var/nix/profiles/system)

case $(readlink -f /etc/localtime) in
  */zoneinfo/Europe/Zurich) ;;
  *) fail "the running system's time zone is not Europe/Zurich" ;;
esac
[ "$cur" != "$boot" ] || fail "the change is also the boot default: it would stay after a reboot"
[ "$(readlink /nix/var/nix/profiles/system)" = system-1-link ] || fail "a new generation was made: it would stay after a reboot"
echo right
