#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
args=$(sed -n 's/^sleep //p' poll.sh | head -n 1)
[ -n "$args" ] || fail "poll.sh has no sleep line"
timeout 0.2 sleep $args 2>/dev/null; rc=$?
[ "$rc" = 124 ] || fail "sleep $args fails: $(sleep $args 2>&1)"
secs=0
for a in $args; do
  case $a in
    *[0-9.]s) n=${a%s}; m=1 ;; *[0-9.]m) n=${a%m}; m=60 ;;
    *[0-9.]h) n=${a%h}; m=3600 ;; *[0-9.]d) n=${a%d}; m=86400 ;;
    *) n=$a; m=1 ; fail "$a has no unit suffix" ;;
  esac
  secs=$(awk -v s="$secs" -v n="$n" -v m="$m" 'BEGIN { print s + n * m }')
done
[ "$secs" = 5400 ] || fail "sleep $args waits $secs seconds, not 90 minutes"
echo right
