#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
bash -ic 'man -w tool' >/dev/null 2>&1 </dev/null || fail "man tool no longer works in a new shell"
bash -ic 'man -w ls' >/dev/null 2>&1 </dev/null || fail "man ls still says no manual entry in a new shell"
echo right
