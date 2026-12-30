#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

usage() { sed -n 's/^usage_usec //p' "/sys/fs/cgroup$(systemctl show -p ControlGroup --value $1)/cpu.stat"; }
for s in api noise; do systemctl is-active --quiet $s || fail "$s is not running"; done
n=/sys/fs/cgroup$(systemctl show -p ControlGroup --value noise)
while [ "$n" != /sys/fs/cgroup ]; do
  [ ! -f $n/cpu.max ] || [ "$(cut -d' ' -f1 $n/cpu.max)" = max ] || fail "${n##*/} is capped"
  n=${n%/*}
done
echo "measuring for 3 seconds"
a=$(usage api) b=$(usage noise)
sleep 3
a=$(($(usage api) - a)) b=$(($(usage noise) - b))
echo "api used $((a / 1000)) ms of CPU, noise $((b / 1000)) ms"
[ "$a" -ge $((5 * b)) ] || fail "api does not get 5 times as much"
echo right
