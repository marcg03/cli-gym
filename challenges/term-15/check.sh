#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
typed '^ *(reset|tput (reset|init|sgr0)|stty sane; *reset|(printf|echo -e?) .*(\\e|\\033|\\x1b)\(B)' || fail "run cat firmware.bin, then reset the terminal"
echo right
