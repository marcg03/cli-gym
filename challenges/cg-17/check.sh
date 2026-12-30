#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

h=$(cat /sys/fs/cgroup/system.slice/cache.service/memory.high) || fail "cache is not running"
[ "$h" = max ] || [ "$h" -ge 146800640 ] || fail "something still holds cache back"
for _ in $(seq 40); do [ -e /run/cache.ready ] && break; sleep 0.5; done
[ -e /run/cache.ready ] || fail "cache is still not ready"
systemctl is-active --quiet cache || fail "cache is not running"
echo right
