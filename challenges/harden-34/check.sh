#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

prop() { systemctl show -p "$1" --value app; }
systemctl is-active --quiet app || fail "app is $(systemctl is-active app)"
pid=$(systemctl show -p MainPID --value app)
inside() { nsenter -t "$pid" -m -- "$@"; }
want=$(systemd-analyze security --offline=yes /root/web.service 2>/dev/null | grep -o 'Overall exposure level.*' | grep -oE '[0-9]+\.[0-9]+')
[ -n "$want" ] || fail "/root/web.service is missing or broken"
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold web.service's score"
systemctl cat web >/dev/null 2>&1 && fail "web.service got installed"
echo right
