#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
out() { bash "$1" < /dev/null > /tmp/.out 2>/dev/null; grep -zqP "$2" /tmp/.out; }
out ok.sh '\A\x1b\[38[;:]2[;:]+255[;:]128[;:]0mok\x1b\[0?m\n?\z' || fail "ok.sh should print the 24-bit color sequence, ok, then the reset"
echo right
