#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
# This drill keeps its store under /tmp/nix-root (see default.nix).
root=${TMPDIR:-/tmp}/nix-root
for f in fonts-a fonts-b; do
  [ -L roots/$f ] && nix-store --check-validity "$(readlink roots/$f)" 2>/dev/null ||
    fail "$f was deleted (gym restart)"
done
a=$(stat -c %i "$root$(readlink roots/fonts-a)"); b=$(stat -c %i "$root$(readlink roots/fonts-b)")
[ "$a" = "$b" ] || fail "fonts-a and fonts-b are still two separate copies"
echo right
