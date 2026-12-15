#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -s sizes.txt ] || fail "sizes.txt is missing or empty"
want=$(nix path-info -S -f . cli static 2>/dev/null | sort -k2 -nr | awk '{print $1, $2}')
got=$(awk 'NF{print $1, $2}' sizes.txt)
[ "$got" = "$want" ] || { echo "failed: sizes.txt should be:"; echo "$want" | sed 's/^/  /'; exit 1; }
echo right
