#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -f greet.1 ] || fail "greet.1 is gone (gym restart)"
out=$(mandoc -T lint greet.1 2>&1)
[ -z "$out" ] || { echo "failed: mandoc still reports:"; echo "$out"; exit 1; }
text=$(MANWIDTH=80 man -l greet.1 2>/dev/null | tr -s ' \n' ' ')
for s in "greet - say hello to someone" "Prints a greeting for name." "With -l, it shouts."; do
  case $text in *"$s"*) ;; *) fail "the page no longer says: $s" ;; esac
done
echo right
