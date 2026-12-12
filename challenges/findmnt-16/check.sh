#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(findmnt -rn -o TARGET,FSROOT | awk '$2 != "/" { print $1 }'  | sort)
[ -n "$(cat out.txt 2>/dev/null)" ] || fail "out.txt is empty"
[ "$(sort out.txt)" = "$want" ] || fail "out.txt does not list the bind mounts"
echo right
