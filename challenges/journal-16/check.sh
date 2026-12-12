#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

for b in $(journalctl --list-boots --no-legend | awk '$1 < 0 { print $1 }'); do
  last=$(journalctl -b "$b" -n 1 -o cat)
  [ "$last" = "System is powering down." ] || want=$last
done
[ -n "$want" ] || fail "the journal has no earlier boots: gym restart"
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold the crashed boot's last message"
echo right
