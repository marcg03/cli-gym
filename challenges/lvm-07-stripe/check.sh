#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

lvs data/fast >/dev/null 2>&1 || fail "no logical volume fast in data"
size=$(lvs --noheadings --units m --nosuffix -o lv_size data/fast | tr -d ' ')
[ "${size%.*}" = 400 ] || fail "fast is ${size} MiB, not 400"
[ "$(lvs --noheadings -o stripes data/fast | tr -d ' ')" = 2 ] || fail "fast is not striped across 2 disks (see lvs -o +stripes)"
echo right
