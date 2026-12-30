#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(systemctl list-units -t slice --state=active --plain --no-legend | awk '{print $1}' | sort)
[ -n "$want" ] || fail "no slices found: this is a bug in the drill"
[ "$(sort out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not list the active slices"
echo right
