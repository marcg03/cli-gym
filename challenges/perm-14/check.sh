#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
[ "$(stat -c %a new.sh)" = "$(stat -c %a old.sh)" ] && { echo right; exit 0; }
echo "failed: new.sh has mode $(stat -c %a new.sh)"; exit 1
