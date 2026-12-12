#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(findmnt -rn -o TARGET,PROPAGATION | awk '$2 != "shared" { print $1 }' | sort)
grep -qx /srv/a out.txt 2>/dev/null || fail "out.txt misses /srv/a"
[ "$(sort out.txt)" = "$want" ] || fail "out.txt does not list exactly the mounts that aren't shared"
echo right
