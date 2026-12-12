#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(awk '$1 == "auth" { for (i = 3; i <= NF; i++) if ($i ~ /\.so$/) { n = split($i, p, "/"); print p[n]; break } }' /etc/pam.d/su)
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not list su's auth modules in order"
echo right
