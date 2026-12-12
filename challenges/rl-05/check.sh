#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
[ -f projects/alpha/src/main.c ] || { echo "failed: projects/alpha/src/main.c does not exist yet"; exit 1; }
echo right
