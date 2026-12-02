#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(findmnt -rn -t tmpfs -o TARGET | sort)
[ "$(sort out.txt 2>/dev/null | sed '/^$/d')" = "$want" ] || fail "out.txt does not list the tmpfs mount points"
echo right
