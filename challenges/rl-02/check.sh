#!/usr/bin/env bash
# Runs in /root, the folder where your ~/.bash_history is. Exit 0 = solved.
procs() { ps -eo stat=,args= -ww; }
running() { procs | grep -qE "^[^TZ][^ ]* +$1\$"; }
stopped() { procs | grep -qE "^T[^ ]* +$1\$"; }
alive() { procs | grep -qE "^[^Z][^ ]* +$1\$"; }
typed() { grep -qxE " *$1 *" .bash_history 2>/dev/null; }
fail() { echo "failed: $1"; exit 1; }

[ -f plan.txt ] || fail "plan.txt does not exist yet"
[ "$(cat plan.txt)" = 'deploy at noon' ] || fail "plan.txt should hold: deploy at noon"
echo right
