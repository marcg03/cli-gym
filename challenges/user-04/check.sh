#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

g=" $(id -nG alice) "
case $g in *" devs "*) ;; *) fail "alice is not in devs" ;; esac
case $g in *" audio "*) ;; *) fail "alice lost her group audio" ;; esac
echo right
