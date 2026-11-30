#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

grep -q '\[bfq\]' /sys/block/vda/queue/scheduler || fail "vda's scheduler is: $(cat /sys/block/vda/queue/scheduler)"
echo right
