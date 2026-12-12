#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
mode() { stat -c %a "$1" 2>/dev/null; }

[ -f private.txt ] || fail "private.txt does not exist yet"
[ -d vault ] || fail "the folder vault does not exist yet"
[ "$(mode private.txt)" = 600 ] || fail "private.txt has mode $(stat -c %A private.txt), not rw-------"
[ "$(mode vault)" = 700 ] || fail "vault has mode $(stat -c %A vault), not rwx------"
echo right
