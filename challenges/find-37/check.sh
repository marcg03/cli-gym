#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
[ -d tree ] || { echo "failed: tree is gone"; exit 1; }
want=$(printf '%s\n' tree tree/e tree/e/keep tree/g tree/g/h tree/g/h/note)
got=$(find tree | sort)
[ "$got" = "$want" ] && { echo right; exit 0; }
echo "failed: tree is not right yet. It holds:"; echo "$got"; exit 1
