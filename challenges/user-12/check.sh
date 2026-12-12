#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
hash=$(awk -F: '$1 == "carol" { print $2 }' /etc/shadow)
case "$hash" in
  '$'*) echo right ;;
  '!'*|'*'*|'') fail "carol's password field in /etc/shadow is still '$hash' (locked or empty)" ;;
  *) fail "carol's password field in /etc/shadow is not a hash" ;;
esac
