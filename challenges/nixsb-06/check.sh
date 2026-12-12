#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(cat out.txt 2>/dev/null)" = "$(nix config show sandbox-paths)" ] || fail "out.txt does not hold sandbox-paths"
echo right
