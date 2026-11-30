#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

case $(cat out.txt 2>/dev/null) in reports.service | reports) ;; *) fail "out.txt does not hold the failed unit" ;; esac
echo right
