#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ -f out.txt ] || fail "out.txt does not exist yet"
want=$(ls /sys/module/cfg80211/holders | sort)
got=$(tr ',' '\n' < out.txt | sed '/^$/d' | sort)
[ "$got" = "$want" ] || fail "out.txt does not list the modules that use cfg80211"
echo right
