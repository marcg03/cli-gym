#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(lvs --noheadings -o lv_name data | tr -d ' ' | sort)
[ "$(sort out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not list data's logical volumes"
echo right
