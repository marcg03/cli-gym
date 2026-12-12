#!/usr/bin/env bash
# Runs in /root, the folder where your ~/.bash_history is. Exit 0 = solved.
procs() { ps -eo stat=,args= -ww; }
running() { procs | grep -qE "^[^TZ][^ ]* +$1\$"; }
stopped() { procs | grep -qE "^T[^ ]* +$1\$"; }
alive() { procs | grep -qE "^[^Z][^ ]* +$1\$"; }
typed() { grep -qxE " *$1 *" .bash_history 2>/dev/null; }
fail() { echo "failed: $1"; exit 1; }

typed 'cat notes.txt' || fail "run cat notes.txt first"
if ! cmp -s notes.txt out.txt; then
  echo "failed: out.txt should hold exactly what cat notes.txt prints. It holds:"
  head -n 5 out.txt 2>/dev/null | sed 's/^/  /'
  exit 1
fi
echo right
