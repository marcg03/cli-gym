#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
act() { systemctl is-active "$1" 2>/dev/null; }
ls /etc/systemd/system/greeter.service.d/*.conf /run/systemd/system/greeter.service.d/*.conf > /dev/null 2>&1 && fail "greeter still has override files"
[ -f /etc/systemd/system/greeter.service ] || fail "greeter's own unit file is gone: gym restart"
env=$(systemctl show -p Environment --value greeter)
[ "$env" = "GREETING=hello" ] || fail "greeter's environment is: $env"
[ "$(act greeter)" = active ] || fail "greeter should run"
tr '\0' '\n' < /proc/$(systemctl show -p MainPID --value greeter)/environ | grep -qx 'GREETING=hello' || fail "greeter runs with the old settings: restart it"
echo right
