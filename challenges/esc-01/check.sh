#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
out() { bash "$1" < /dev/null > /tmp/.out 2>/dev/null; grep -zqP "$2" /tmp/.out; }
out tag.sh '\A\x1b\[38;5;208mnix\x1b\[0?m\n?\z' || fail "tag.sh should print the color 208 sequence, nix, then the reset"
echo right
