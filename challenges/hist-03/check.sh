#!/usr/bin/env bash
# Runs in /root, the folder where your ~/.bash_history is. Exit 0 = solved.
procs() { ps -eo stat=,args= -ww; }
running() { procs | grep -qE "^[^TZ][^ ]* +$1\$"; }
stopped() { procs | grep -qE "^T[^ ]* +$1\$"; }
alive() { procs | grep -qE "^[^Z][^ ]* +$1\$"; }
typed() { grep -qxE " *$1 *" .bash_history 2>/dev/null; }
fail() { echo "failed: $1"; exit 1; }

[ -f big-orders.txt ] || fail "big-orders.txt does not exist yet"
awk -F, '$3 > 100 {print $1}' orders.csv | sort | cmp -s - big-orders.txt || fail "big-orders.txt is not what that command writes"
echo right
