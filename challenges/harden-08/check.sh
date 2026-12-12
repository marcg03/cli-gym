#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

prop() { systemctl show -p "$1" --value app; }
systemctl is-active --quiet app || fail "app is $(systemctl is-active app)"
pid=$(systemctl show -p MainPID --value app)
inside() { nsenter -t "$pid" -m -- "$@"; }
grep -q . /srv/secret || fail "/srv/secret is gone on the machine"
[ -n "$(inside cat /srv/secret 2>/dev/null)" ] && fail "app can still read /srv/secret"
inside test -e /srv/data || fail "app lost more than /srv/secret"
echo right
