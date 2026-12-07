#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -s out.txt ] || fail "out.txt is empty"
case "$(cat out.txt)" in billing|./billing|/root/billing) ;; *) fail "out.txt holds: $(cat out.txt)" ;; esac
echo right
