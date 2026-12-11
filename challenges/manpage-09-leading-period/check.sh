#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
text=$(MANWIDTH=80 man -l greet.1 2>/dev/null | tr -s ' \n' ' ')
case $text in *".greetrc is read first."*) ;; *) fail "man -l greet.1 still doesn't show the sentence" ;; esac
case $text in *"Prints a greeting"*) ;; *) fail "the rest of the description is gone" ;; esac
echo right
