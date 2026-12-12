#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
grep -qF "$(ssh-keygen -lf .ssh/id_ed25519.pub | cut -d' ' -f2)" /home/ops/keys.txt 2>/dev/null || fail "/home/ops/keys.txt does not list your key"
echo right
