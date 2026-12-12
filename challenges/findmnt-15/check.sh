#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(for d in /persist /srv /srv/www /scratch; do mountpoint -q $d && echo $d; done | sort)
[ "$(sort out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not list the mount points"
echo right
