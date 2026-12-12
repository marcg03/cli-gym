#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
for f in main.py README.md; do
  cmp -s "templates/python/$f" "new/$f" || fail "new/$f is not the template's $f"
done
[ -e new/main.sh ] && fail "new has the shell template's files"
true
echo right
