#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

prop() { systemctl show -p "$1" --value app; }
systemctl is-active --quiet app || fail "app is $(systemctl is-active app)"
pid=$(systemctl show -p MainPID --value app)
inside() { nsenter -t "$pid" -m -- "$@"; }
[ -f gate.sh ] || fail "there is no gate.sh"
grep -q -- --threshold gate.sh || fail "gate.sh does not use --threshold"
bash gate.sh "$CHALLENGE/start/locked.service" >/dev/null 2>&1 || fail "gate.sh rejects a locked-down unit"
bash gate.sh "$CHALLENGE/start/open.service" >/dev/null 2>&1 && fail "gate.sh accepts an exposed unit"
echo right
