#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

for _ in $(seq 10); do
  n=$(podman top pool args 2>/dev/null | grep -c '^sleep infinity')
  [ "$n" -ge 10 ] && break
  sleep 0.5
done
[ "$n" -ge 10 ] || fail "pool runs $n workers"
echo right
