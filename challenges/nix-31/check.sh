#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
X="--extra-experimental-features ca-derivations"
out=$(nix build $X -f . v1 v2 --no-link --print-out-paths 2>&1) || { echo "failed: building v1 and v2 fails:"; echo "$out" | tail -n 4 | sed 's/^/  /'; exit 1; }
a=$(echo "$out" | sed -n 1p); b=$(echo "$out" | sed -n 2p)
[ -n "$a" ] && [ "$a" = "$b" ] || fail "v1 and v2 still get different store paths: $a and $b"
[ "$(nix store cat $X "$a" 2>/dev/null)" = hello ] || fail "the result should still be the greeting file"
d1=$(nix eval $X --raw -f . v1.drvPath 2>/dev/null); d2=$(nix eval $X --raw -f . v2.drvPath 2>/dev/null)
[ "$d1" != "$d2" ] || fail "v1 and v2 are now the same recipe: keep their own comments"
! nix derivation show $X "$d1^*" 2>/dev/null | grep -q '"hash"' || fail "that's a fixed-output derivation, whose hash you must know in advance: let Nix name the output after the build"
echo right
