#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ -f greet.sh ] || fail "greet.sh is missing"
t() { got=$(bash greet.sh "${@:2}" 2>&1); [ "$got" = "$1" ] || fail "bash greet.sh ${*:2} printed '$got', not '$1'"; }
t 'hello world'
t 'hello Ana' -n Ana
t 'HELLO ANA' -l -n Ana
t 'HELLO BEN' -n Ben -l
echo right
