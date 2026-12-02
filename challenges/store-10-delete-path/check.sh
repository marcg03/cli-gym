#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
alive app || fail "app is gone (gym restart)"
alive scratch && alive editor || fail "you deleted more than old-tool (gym restart)"
alive old-tool && fail "old-tool is still in the store"
echo right
