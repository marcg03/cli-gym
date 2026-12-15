#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
[ -d vault ] || { echo "failed: vault doesn't exist"; exit 1; }
[ "$(stat -c %a vault)" = 700 ] && { echo right; exit 0; }
echo "failed: vault has mode $(stat -c %a vault)"; exit 1
