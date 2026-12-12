#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

size=$(lvs --noheadings --units m --nosuffix -o lv_size data/web | tr -d ' ')
[ "${size%.*}" = 300 ] || fail "web is ${size} MiB, not 300"
fs=$(df -m --output=size /srv | tail -1 | tr -d ' ')
[ "$fs" -ge 270 ] || fail "the filesystem on /srv is still ${fs} MiB: it didn't grow with the volume"
echo right
