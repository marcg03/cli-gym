#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
pinned=$(gym-nixpkgs pinned)
[ -d chime-2.3 ] || fail "there is no folder chime-2.3 yet"
d=$(diff -rq "$pinned/upstream/chime-2.3" chime-2.3) || { echo "failed: chime-2.3 is not chime's source:"; echo "$d" | sed 's/^/  /'; exit 1; }
echo right
