#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
rc=$HOME/.config/htop/htoprc
[ -f "$rc" ] || { echo right; exit 0; }
v=$(sed -n 's/^\.tree_view=//p' "$rc" | head -1)
[ "$v" = 0 ] || fail "htop still opens as a tree"
echo right
