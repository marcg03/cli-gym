#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

for f in /proc/[0-9]*/fd/5; do
  [ "$(readlink "$f")" = "$PWD/log.txt" ] || continue
  case $(readlink "${f%/fd/5}/exe") in */bash|*/zsh) ok=1 ;; esac
done
[ -n "$ok" ] || fail "no shell has log.txt open as fd 5"
echo right
