#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(for b in $(journalctl --list-boots --no-legend | awk '{ print $1 }'); do
  if journalctl -b "$b" -u backup -p err -q | grep -q .; then echo "$b"; break; fi
done)
[ -n "$want" ] || fail "the journal has no earlier boots: gym restart"
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold the offset of the first failing boot"
echo right
