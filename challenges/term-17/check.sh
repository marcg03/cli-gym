#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
case ${COLORTERM:-} in truecolor|24bit) ;; *)
  typed '^ *export +COLORTERM=.?(truecolor|24bit)' || fail "COLORTERM is '${COLORTERM:-}' in this shell" ;;
esac
echo right
