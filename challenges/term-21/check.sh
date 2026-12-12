#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
# One stty setting per line, so -echo and echo don't match each other.
has() { stty -a | tr ' ;' '\n\n' | grep -qx -- "$1"; }
key() { stty -a | tr ';' '\n' | sed -n "s/^ *$1 = //p"; }
has -tostop || fail "background jobs still stop when they print (tostop)"
[ -f report.done ] || fail "the report has not finished yet"
echo right
