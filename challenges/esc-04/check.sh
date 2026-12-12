#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
out() { bash "$1" < /dev/null > /tmp/.out 2>/dev/null; grep -zqP "$2" /tmp/.out; }
out link.sh '\x1b\]8;[^;]*;https://nixos\.org/manual(\x07|\x1b\\)manual\x1b\]8;;(\x07|\x1b\\)' || fail "link.sh should print OSC 8 with the URL, manual, then OSC 8 with no URL"
echo right
