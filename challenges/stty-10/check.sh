#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
# One stty setting per line, so -echo and echo don't match each other.
has() { stty -a | tr ' ;' '\n\n' | grep -qx -- "$1"; }
key() { stty -a | tr ';' '\n' | sed -n "s/^ *$1 = //p"; }
[ "$(cat saved.txt 2>/dev/null)" = "$(stty -g)" ] || fail "saved.txt does not hold the settings as stty -g prints them"
echo right
