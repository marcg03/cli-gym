#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
conf=$HOME/.config/foot/foot.ini
foot --check-config -c "$conf" > /tmp/.foot 2>&1 || { grep -v "UTF-8 locale" /tmp/.foot; fail "foot still rejects the config"; }
grep -qE '^ *lines *= *5000' "$conf" || fail "the scrollback should still be 5000 lines"
grep -qE '^ *font *= *monospace:size=11' "$conf" || fail "keep the font setting"
echo right
