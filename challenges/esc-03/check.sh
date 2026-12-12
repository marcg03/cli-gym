#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
out() { bash "$1" < /dev/null > /tmp/.out 2>/dev/null; grep -zqP "$2" /tmp/.out; }
out title.sh '\x1b\][02];build done(\x07|\x1b\\)' || fail "title.sh should print OSC 2 (or 0) with the title, ended by BEL or ESC \\"
echo right
