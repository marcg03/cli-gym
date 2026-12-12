#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

prop() { systemctl show -p "$1" --value app; }
systemctl is-active --quiet app || fail "app is $(systemctl is-active app)"
pid=$(systemctl show -p MainPID --value app)
inside() { nsenter -t "$pid" -m -- "$@"; }
[ -e /etc/app.conf ] && fail "/etc/app.conf exists on the machine too"
[ "$(inside cat /etc/app.conf 2>/dev/null)" = "$(cat /srv/conf/app.conf)" ] || fail "app doesn't see /srv/conf/app.conf at /etc/app.conf"
inside sh -c 'echo x >> /etc/app.conf' 2>/dev/null && fail "app can write /etc/app.conf"
echo right
