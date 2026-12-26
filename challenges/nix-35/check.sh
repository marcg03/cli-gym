#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -s changed.txt ] || fail "changed.txt is missing or empty"
got=$(sed 's|^\./||' changed.txt | sort)
want=$(printf '%s\n' Makefile include/tinyfx.h src/presets.c)
missing=$(comm -13 <(echo "$got") <(echo "$want") | wc -l)
extra=$(comm -23 <(echo "$got") <(echo "$want"))
[ -z "$extra" ] || { echo "failed: nixpkgs doesn't change:"; echo "$extra" | sed 's/^/  /'; exit 1; }
[ "$missing" = 0 ] || fail "$missing changed files are missing from changed.txt"
echo right
