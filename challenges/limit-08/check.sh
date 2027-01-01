#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ -e /run/build ] || fail "build.sh has not run yet"
run() { sed -n "s/^$1=//p" /run/build; }
prop() { sed -n "s/^$1=//p" /run/build.unit; }
case $(run unit) in session-*) fail "build.sh ran in your login's own group, $(run unit)" ;; esac
[[ $(run unit) = *.scope ]] || fail "systemd started build.sh itself, in $(run unit), not your shell"
[ "$(prop MemoryMax)" = 209715200 ] || fail "the memory limit of its group was $(prop MemoryMax)"
[ "$(run TARGET)" = release ] || fail "build.sh ran with TARGET=$(run TARGET)"
[ "$(run cwd)" = /root ] || fail "build.sh ran in $(run cwd)"
grep -q TARGET run.sh && fail "run.sh passes TARGET by name: another variable would still be lost"
echo right
