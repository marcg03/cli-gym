#!/usr/bin/env bash
# Runs in /root, the folder where your ~/.bash_history is. Exit 0 = solved.
procs() { ps -eo stat=,args= -ww; }
running() { procs | grep -qE "^[^TZ][^ ]* +$1\$"; }
stopped() { procs | grep -qE "^T[^ ]* +$1\$"; }
alive() { procs | grep -qE "^[^Z][^ ]* +$1\$"; }
typed() { grep -qxE " *$1 *" .bash_history 2>/dev/null; }
fail() { echo "failed: $1"; exit 1; }

typed 'sleep 903 *&' || fail "start sleep 903 in the background first"
typed 'kill( -[A-Z0-9]+)? [0-9]+' || fail "end it with kill and its PID"
alive 'sleep 903' && fail "sleep 903 is still there"
echo right
