#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
grep -q 'main.c' Makefile || fail "keep main.c as a prerequisite"
rm -rf build; make -s >/dev/null 2>&1 || fail "make fails"
sleep 1; touch build/other.txt
make -q build/app || fail "build/app is rebuilt again"
echo right
