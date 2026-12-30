#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
log=$(nix flake check ./site 2>&1) || fail "nix flake check ./site still fails"
grep -q "unknown flake output" <<< "$log" && fail "nix flake check ./site warns about an output it does not know"
[ "$(nix eval --raw ./site#games.chess.name 2>/dev/null)" = chess-1.4 ] || fail "nix build ./site#games.chess no longer works"
[ "$(nix eval --raw ./site#games.go.name 2>/dev/null)" = go-0.9 ] || fail "nix build ./site#games.go no longer works"
nix flake show --json ./site 2>/dev/null | grep -q '"name": *"hello-2.1"' || fail "nix flake show ./site no longer lists hello"
echo right
