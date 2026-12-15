#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
# Lines without leading or trailing blanks, runs of blanks squeezed, no empty lines.
norm() { sed 's/^[[:blank:]]*//; s/[[:blank:]]*$//; s/[[:blank:]][[:blank:]]*/ /g; /^$/d'; }
[ -s out.txt ] || fail "out.txt is empty"
want=$( { ps -s "$(ps -o sid= -p "$(pgrep -f 'worker 4242')" | tr -d ' ')" -o pid= ; } 2>/dev/null | norm | sort)
got=$(norm < out.txt | sort)
[ -n "$want" ] || fail "the drill's processes are gone: gym restart"
[ "$got" = "$want" ] || { echo "failed: out.txt is not right yet. It holds:"; cat out.txt; exit 1; }
echo right
