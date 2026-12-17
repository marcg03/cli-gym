#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -s out.txt ] || fail "out.txt is missing or empty"
grep -q '^hello, ' out.txt && fail "out.txt holds the image's greeting: your command went to its program as arguments"
[ "$(cat out.txt)" = "$(printf 'greeting = hello\nlanguage = en')" ] || fail "out.txt is not the content of /etc/tool.conf"
echo right
