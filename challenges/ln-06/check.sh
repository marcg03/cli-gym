#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -L www/html/assets/logo.png ] || fail "www/html/assets/logo.png is not a symlink"
t=$(readlink www/html/assets/logo.png)
case $t in /*) fail "the link holds an absolute path: $t";; esac
[ "$(cat www/html/assets/logo.png 2>/dev/null)" = logo ] || fail "the link doesn't reach media/logo.png"
echo right
