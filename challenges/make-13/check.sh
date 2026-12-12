#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
rm -f release.tar; make -s release >/dev/null 2>&1 || fail "make release fails"
[ "$(tar -tf release.tar | grep -v '/$' | sort | tr '\n' ' ')" = "./app.js ./index.html " ] || fail "release.tar holds: $(tar -tf release.tar | tr '\n' ' ')"
echo right
