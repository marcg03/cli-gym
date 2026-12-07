#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
out=$(bash spin.sh)
case $out in "$(tput civis)"*) ;; *) fail "spin.sh should hide the cursor first" ;; esac
case $out in *"$(tput cnorm)") ;; *) fail "spin.sh should show the cursor again at the end" ;; esac
echo right
