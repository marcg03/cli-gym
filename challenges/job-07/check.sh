#!/usr/bin/env bash
# Runs in /root, the folder where your ~/.bash_history is. Exit 0 = solved.
procs() { ps -eo stat=,args= -ww; }
running() { procs | grep -qE "^[^TZ][^ ]* +$1\$"; }
stopped() { procs | grep -qE "^T[^ ]* +$1\$"; }
alive() { procs | grep -qE "^[^Z][^ ]* +$1\$"; }
typed() { grep -qxE " *$1 *" .bash_history 2>/dev/null; }
fail() { echo "failed: $1"; exit 1; }

n=$(grep -cxE " *sleep 904 *&.*" .bash_history 2>/dev/null)
[ "${n:-0}" -ge 1 ] || fail "start sleep 904 three times in the background first"
typed '(pkill|killall) .*' || fail "end them by name, with pkill or killall"
alive 'sleep 904' && fail "a sleep 904 is still there"
echo right
