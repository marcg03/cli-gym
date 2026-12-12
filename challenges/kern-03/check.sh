#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

out=$(timeout 1 tail -f app.log 2>&1 >/dev/null)
case $out in *inotify*) fail "tail -f still can't use inotify" ;; esac
true
echo right
