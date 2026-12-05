#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
p=$(nix eval --raw ./site#packages.x86_64-linux.default.outPath 2>/dev/null) || fail "the flake still has no default package"
[ "$p" = "$(nix eval --raw ./site#tool.outPath)" ] || fail "the default package is not tool"
[ "$(grep -c 'tool "tool-1.0"' site/flake.nix)" = 1 ] || fail "tool is defined twice"
echo right
