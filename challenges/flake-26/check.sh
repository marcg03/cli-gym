#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ "$(nix eval --raw ./site#hello.name 2>/dev/null)" = hello-2.1 ] || fail "nix build ./site#hello still does not find the package"
log=$(nix flake check ./site 2>&1) || fail "nix flake check ./site still fails"
grep -q "unknown flake output" <<< "$log" && fail "nix flake check ./site warns about an output it does not know"
echo right
