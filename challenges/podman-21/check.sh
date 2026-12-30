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

pid=$(podman inspect -f '{{.State.Pid}}' api)
[ "$pid" = "$(cat /run/api.pid)" ] || fail "api was restarted"
q=$(lowest cpu.max)
[ "$q" = max ] || [ "$q" -ge 100000 ] || fail "api may still use only $((q / 1000)) ms of CPU per 100 ms"
echo right
