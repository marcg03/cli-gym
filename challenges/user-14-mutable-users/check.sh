#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
got=$(tr -d ' ;\n' < out.txt 2>/dev/null)
[ "$got" = users.mutableUsers=false ] || fail "out.txt does not hold the option and its value (option = value)"
echo right
