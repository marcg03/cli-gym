#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

typed() { grep -qE "$1" .bash_history 2>/dev/null; }
typed 'setpriv .*--no-new-privs|setpriv .*--nnp' || fail "you did not use setpriv's no_new_privs"
[ "$(cat out.txt 2>/dev/null)" = "$(id -u alice)" ] || fail "out.txt does not hold alice's own uid"
echo right
