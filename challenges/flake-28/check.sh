#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
nix search --json ./site chess 2>/dev/null | grep -q '"legacyPackages.x86_64-linux.games.chess"' || fail "nix search ./site chess does not find games.chess"
[ "$(nix eval --raw ./site#games.chess.name 2>/dev/null)" = chess-1.4 ] || fail "nix build ./site#games.chess no longer works"
echo right
