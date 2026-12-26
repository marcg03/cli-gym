#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
pinned=$(gym-nixpkgs pinned)
file=pkgs/by-name/ti/tinyfx/package.nix
[ -s out.txt ] || fail "out.txt is missing or empty"
got=$(cat out.txt)
# In the self-tests, the store is in another folder: compare from /nix/store on.
store() { echo "/nix/store/${1#*/nix/store/}"; }
got=$(store "$got")
[ "$got" != "$(store "$(gym-nixpkgs latest)")/$file" ] || fail "that is the right file, but not in the nixpkgs that app uses"
[ "$got" = "$(store "$pinned")/$file" ] || fail "out.txt does not hold the path of the file that defines tinyfx"
echo right
