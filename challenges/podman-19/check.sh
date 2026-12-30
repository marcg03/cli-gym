#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

# lowest FILE: the smallest limit in FILE on the way from PID up to the root
lowest() {
  local d=/sys/fs/cgroup$(sed -n 's/^0:://p' /proc/$pid/cgroup) v min=max
  while [ "$d" != /sys/fs/cgroup ]; do
    v=$(cut -d' ' -f1 "$d/$1" 2>/dev/null || echo max)
    if [ "$v" != max ] && { [ "$min" = max ] || [ "$v" -lt "$min" ]; }; then min=$v; fi
    d=${d%/*}
  done
  echo "$min"
}

pid=$(podman inspect -f '{{.State.Pid}}' web)
[ "$pid" = "$(cat /run/web.pid)" ] || fail "web was restarted"
[ "$(lowest memory.max)" = 104857600 ] || fail "web's memory limit is $(lowest memory.max)"
[ "$(podman inspect -f '{{.HostConfig.Memory}}' web)" = 104857600 ] || fail "podman does not know the limit"
echo right
