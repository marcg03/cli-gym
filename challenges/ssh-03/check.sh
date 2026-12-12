#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -f id_ana.pub ] || fail "id_ana.pub is missing"
[ "$(cut -d' ' -f1,2 id_ana.pub)" = "$(cut -d' ' -f1,2 /tmp/.orig)" ] || fail "id_ana.pub is not the public half of id_ana"
echo right
