#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ -e /run/test ] || fail "test.sh has not run yet"
run() { sed -n "s/^$1=//p" /run/test; }
prop() { sed -n "s/^$1=//p" /run/test.unit; }
case $(run unit) in session-*) fail "test.sh ran in your login's own group, $(run unit)" ;; esac
[ "$(prop RuntimeMaxUSec)" = 2s ] || fail "its group had a time limit of $(prop RuntimeMaxUSec)"
[[ $(run unit) = *.scope ]] || fail "systemd started test.sh itself, in $(run unit), not your shell"
pgrep -f '^sleep 7171' > /dev/null && fail "a server (sleep 7171) is still running"
echo right
