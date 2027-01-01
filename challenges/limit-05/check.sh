#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ -e /run/build ] || fail "build.sh has not run yet"
run() { sed -n "s/^$1=//p" /run/build; }
prop() { sed -n "s/^$1=//p" /run/build.unit; }
case $(run unit) in session-*) fail "build.sh ran in your login's own group, $(run unit)" ;; esac
[ "$(run unit)" = build.scope ] || fail "its unit was $(run unit)"
[ "$(prop MemoryMax)" = 314572800 ] || fail "the memory limit of its group was $(prop MemoryMax)"
[ "$(prop CPUQuotaPerSecUSec)" = 500ms ] || fail "its CPU time per second was $(prop CPUQuotaPerSecUSec)"
echo right
