#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

prop() { systemctl show -p "$1" --value app; }
systemctl is-active --quiet app || fail "app is $(systemctl is-active app)"
pid=$(systemctl show -p MainPID --value app)
inside() { nsenter -t "$pid" -m -- "$@"; }
mask=$(awk '/^CapBnd:/ { print $2 }' /proc/$pid/status)
(( 0x$mask & (1 << 16) )) && fail "app still has cap_sys_module"
[ "$(prop ProtectKernelModules)" = yes ] || fail "ProtectKernelModules is not yes"
echo right
