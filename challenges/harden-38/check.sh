#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

prop() { systemctl show -p "$1" --value app; }
systemctl is-active --quiet app || fail "app is $(systemctl is-active app)"
pid=$(systemctl show -p MainPID --value app)
inside() { nsenter -t "$pid" -m -- "$@"; }
[ -s /root/report.txt ] || fail "there is no /root/report.txt"
[ "$(cat /root/report.txt)" = "$(inside cat /tmp/report.txt)" ] || fail "/root/report.txt is not app's report"
echo right
