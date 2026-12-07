#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
out() { bash "$1" < /dev/null > /tmp/.out 2>/dev/null; grep -zqP "$2" /tmp/.out; }
out build.sh '\Aworking\.\.\.\n\x1b\[1?A\r?\x1b\[[02]?Kdone\n?\z' || fail "build.sh should print working..., then move up one line, erase it and print done"
echo right
