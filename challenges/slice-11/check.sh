#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

c=/sys/fs/cgroup/customers.slice b=/sys/fs/cgroup/batch.slice
for d in $c $b $c/*.service $b/*.service; do
  [ "$(cut -d' ' -f1 $d/cpu.max 2>/dev/null || echo max)" = max ] || fail "${d##*/} has a cap, which also holds it back when the CPU is free"
done
wc=$(cat $c/cpu.weight 2>/dev/null || echo 100) wb=$(cat $b/cpu.weight 2>/dev/null || echo 100)
[ "$wc" = $((3 * wb)) ] || fail "the shares are $wc to $wb, not 3 to 1"
echo right
