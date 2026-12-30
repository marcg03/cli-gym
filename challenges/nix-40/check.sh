#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -f app/version.nix ] || fail "app/version.nix is gone"
pinned=$(gym-nixpkgs pinned)
latest=$(gym-nixpkgs latest)
version() { nix eval --raw -f app/version.nix 2>/dev/null; }
linked() { nix eval --raw --inputs-from ./app nixpkgs#tinyfx.version 2>/dev/null; }
[ "$(linked)" = 1.4 ] || fail "app itself must keep pinning tinyfx 1.4: only app/version.nix needs a change"
got=$(version) || { nix eval --raw -f app/version.nix; fail "app/version.nix does not evaluate"; }
[ "$got" = 1.4 ] || fail "app/version.nix gives '$got', but app links 1.4"

# Move app to the newer nixpkgs for a moment: the file has to follow.
old=$(mktemp -d)
cp app/flake.nix app/flake.lock "$old"
trap 'cp "$old/flake.nix" "$old/flake.lock" app/; rm -rf "$old"' EXIT
sed -i "s|$pinned|$latest|" app/flake.nix
nix flake lock ./app 2>/dev/null
[ "$(linked)" = 1.6 ] || fail "app/flake.nix was changed: only app/version.nix needs a change"
[ "$(version)" = 1.6 ] || fail "right for now, but after an update of app's flake.lock to tinyfx 1.6, app/version.nix still gives '$(version)'"
echo right
