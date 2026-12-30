#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
log=$(nix flake check ./site 2>&1) || fail "nix flake check ./site still fails"
grep -q "unknown flake output" <<< "$log" && fail "nix flake check ./site warns about an output it does not know"
out=$(nix eval --raw ./site#overlays.default --apply 'o: let prev = { tool = { version = "1"; }; }; final = prev // o final prev // { tool = (o final prev).tool // { extra = "x"; }; }; in "${final.tool.version} ${final.banner} ${final.tool.extra}"' 2>/dev/null) || fail "the overlay no longer works"
[ "$out" = "1-patched tool 1-patched x" ] || fail "the overlay does something else than before"
echo right
