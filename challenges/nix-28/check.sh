#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
p=$(cat path.txt)
! nix path-info "$p" >/dev/null 2>&1 || fail "the package is in your store now: list it without fetching it"
[ -s files.txt ] || fail "files.txt is missing or empty"
want=$(nix store ls --store "file://$PWD/cache" -R "$p" 2>/dev/null)
got=$(sort files.txt)
[ "$got" = "$(echo "$want" | sort)" ] || { echo "failed: files.txt should list:"; echo "$want" | sed 's/^/  /'; exit 1; }
echo right
