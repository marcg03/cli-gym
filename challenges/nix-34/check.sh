#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
pinned=$(gym-nixpkgs pinned)
# The source with the changes, built by the check itself.
patched() { nix build --impure --no-link --print-out-paths --expr "with (builtins.getFlake \"path:$pinned\").legacyPackages.x86_64-linux; srcOnly tinyfx" 2>/dev/null; }
root=${GYM_NIX_ROOT:-${TMPDIR:-/tmp}/nix-root}
want=$root$(patched)
[ -e tinyfx-src ] || [ -L tinyfx-src ] || fail "there is no tinyfx-src yet"
got=tinyfx-src
[ ! -L tinyfx-src ] || got=$root$(readlink tinyfx-src)
[ -d "$got" ] || fail "tinyfx-src is not a folder"
! diff -rq "$pinned/upstream/tinyfx-1.4" "$got" >/dev/null || fail "that is the released source, without nixpkgs's changes"
d=$(diff -rq "$want" "$got") || { echo "failed: not the source that gets compiled:"; echo "$d" | sed "s|$want|expected|; s|$got|tinyfx-src|" | sed 's/^/  /'; exit 1; }
echo right
