#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ -e /run/build ] || fail "build.sh has not run yet"
run() { sed -n "s/^$1=//p" /run/build; }
prop() { sed -n "s/^$1=//p" /run/build.unit; }
case $(run unit) in session-*) fail "build.sh ran in your login's own group, $(run unit)" ;; esac
[[ $(run unit) = *.scope ]] || fail "systemd started build.sh itself, in $(run unit), not your shell"
[ "$(prop CPUQuotaPerSecUSec)" = infinity ] || fail "it is capped even when the CPU is free"
w=$(prop CPUWeight)
[ "$w" = idle ] || [ "$w" = 1 ] || fail "its share of the CPU was: $w"
echo right
