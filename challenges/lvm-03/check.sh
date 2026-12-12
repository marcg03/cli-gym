#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(vgs --noheadings -o pv_count data 2>/dev/null | tr -d ' ')" = 2 ] || fail "there is no volume group data with both disks (see vgs)"
echo right
