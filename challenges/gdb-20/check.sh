#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -s out.txt ] || fail "out.txt is empty"
want=$(printf 'draw_text 840\nload_font 970\nmain 7000\nplay_sound 1411')
[ "$(sort out.txt)" = "$want" ] || fail "out.txt is not right yet; it starts with: $(head -n 1 out.txt)"
echo right
