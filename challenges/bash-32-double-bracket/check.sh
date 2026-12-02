#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ "$(bash kind.sh 2>&1)" = text ] || fail "kind.sh prints: $(bash kind.sh 2>&1)"
[ "$(sed 's/my report.txt/my song.mp3/' kind.sh | bash 2>&1)" = other ] || fail "it says text for a .mp3 too"
echo right
