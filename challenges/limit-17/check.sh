#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

systemctl reset-failed build.scope 2> /dev/null
for i in 1 2; do
  rm -f /run/build
  ./run.sh > /dev/null 2>&1
  [ -e /run/build ] || fail "run.sh did not start the build on run $i, after a build that took too long"
  prop() { sed -n "s/^$1=//p" /run/build.unit; }
  [ "$(prop Id)" = build.scope ] || fail "the build ran in $(prop Id)"
  [ "$(prop RuntimeMaxUSec)" = 1s ] || fail "the time limit was $(prop RuntimeMaxUSec)"
  for _ in $(seq 20); do systemctl is-active --quiet build.scope || break; sleep 0.1; done
done
echo right
