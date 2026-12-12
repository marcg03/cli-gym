#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(lvs --noheadings -o lv_name data | tr -d ' ' | sort)
other=$(lvs --noheadings -o lv_name backup | tr -d ' ')
for lv in $other; do
    grep -qx "$lv" out.txt 2>/dev/null && fail "out.txt lists $lv, which is in another volume group"
done
[ "$(sort out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not list data's logical volumes"
echo right
