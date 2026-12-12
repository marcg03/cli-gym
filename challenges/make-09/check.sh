#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
grep -q "^%\.o: *%\.c" Makefile || fail "there is no %.o: %.c rule"
grep -q "\$<" Makefile || fail "the rule does not use \$<"
rm -f calc *.o
make -s >/dev/null 2>&1 || fail "make fails"
[ "$(./calc)" = 43 ] || fail "calc is not built"
echo right
