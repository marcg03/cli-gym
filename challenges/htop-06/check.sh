#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
rc=$HOME/.config/htop/htoprc
[ -f "$rc" ] || fail "htop saved no settings: did it quit normally?"
# Global settings are plain lines; the first screen tab's (Main) start with a dot.
global() { sed -n "s/^$1=//p" "$rc" | head -1; }
main() { sed -n "s/^\.$1=//p" "$rc" | head -1; }
d=$(global delay)
[ "$d" = 50 ] || fail "htop's saved delay is $d tenths of a second"
echo right
