#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
want="112 10.0.4.17
47 10.0.4.2
30 10.0.4.170"
[ -s out.txt ] || { echo "failed: out.txt is missing or empty"; exit 1; }
[ "$(awk 'NF {print $1, $2}' out.txt)" = "$want" ] || { echo "failed: out.txt should hold (spacing doesn't matter):"; echo "$want" | sed 's/^/  /'; exit 1; }
echo right
