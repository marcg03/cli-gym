#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ -f out.txt ] || fail "out.txt does not exist yet"
want=$(findmnt -rno TARGET,SOURCE | awk '$2 ~ /^\/dev\/vda\[/ { print $1 }' | sort)
got=$(sort out.txt | sed '/^$/d')
[ "$got" = "$want" ] || fail "out.txt does not list the bind-mounted folders"
echo right
