#!/usr/bin/env bash
# Runs in /root, the folder where your ~/.bash_history is. Exit 0 = solved.
procs() { ps -eo stat=,args= -ww; }
running() { procs | grep -qE "^[^TZ][^ ]* +$1\$"; }
stopped() { procs | grep -qE "^T[^ ]* +$1\$"; }
alive() { procs | grep -qE "^[^Z][^ ]* +$1\$"; }
typed() { grep -qxE " *$1 *" .bash_history 2>/dev/null; }
fail() { echo "failed: $1"; exit 1; }

typed 'sleep 800' || fail "start sleep 800 in the foreground first (without &)"
typed 'bg( %?[0-9]+)?' || fail "you haven't used bg yet"
stopped 'sleep 800' && fail "sleep 800 is still stopped"
running 'sleep 800' || fail "no sleep 800 is running"
echo right
