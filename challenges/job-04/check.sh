#!/usr/bin/env bash
# Runs in /root, the folder where your ~/.bash_history is. Exit 0 = solved.
procs() { ps -eo stat=,args= -ww; }
running() { procs | grep -qE "^[^TZ][^ ]* +$1\$"; }
stopped() { procs | grep -qE "^T[^ ]* +$1\$"; }
alive() { procs | grep -qE "^[^Z][^ ]* +$1\$"; }
typed() { grep -qxE " *$1 *" .bash_history 2>/dev/null; }
fail() { echo "failed: $1"; exit 1; }

typed 'sleep 900 *&' || fail "start sleep 900 in the background first"
typed 'jobs( -l)?' || fail "you haven't listed your jobs yet"
typed 'fg( %?[0-9]+)?' || fail "you haven't used fg yet"
alive 'sleep 900' && fail "sleep 900 is still there"
echo right
