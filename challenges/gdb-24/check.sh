#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
out=$(gdb -q -batch -ex 'print room' ./app 2>&1)
[ "$(tail -n 1 <<< "$out")" = '$1 = 21.5 C' ] || fail "in gdb ./app, print room shows: $(tail -n 1 <<< "$out")"
# A script in a folder nobody trusted must still be refused.
other=$(mktemp -d)
trap 'rm -rf "$other"' EXIT
cp app "$other/app"
echo 'print("loaded")' > "$other/app-gdb.py"
if gdb -q -batch "$other/app" 2>&1 | grep -qx loaded; then fail "gdb now also runs scripts from other folders, such as $other"; fi
echo right
