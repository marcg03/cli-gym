#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

size=$(lvs --noheadings --units m --nosuffix -o lv_size data/web 2>/dev/null | tr -d ' ')
[ -n "$size" ] || fail "there is no logical volume web in data (see lvs)"
[ "${size%.*}" = 100 ] || fail "web is $size MiB, not 100"
echo right
