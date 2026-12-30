#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

got=$(cat out.txt 2>/dev/null)
[ "${got%/}" = /sys/fs/cgroup/shop.slice/shop-data.slice/shop-data-main.slice ] || fail "out.txt does not hold the slice's folder"
echo right
