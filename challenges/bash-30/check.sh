#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
grep -qE '(local|declare) -n' lib.sh || fail "use a nameref"
r=$(bash -c '. ./lib.sh; set_var color "dark red"; echo "$color"')
[ "$r" = "dark red" ] || fail "set_var color 'dark red' gives: $r"
echo right
