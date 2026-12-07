#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
ls /root/core* >/dev/null 2>&1 || fail "no core file in /root"
file /root/core* | grep -q "core file.*from '\./parse\|core file.*from '/root/parse" || fail "no core of parse: $(file /root/core*)"
echo right
