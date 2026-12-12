#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
v=$(sed -n 's/^RuntimeMaxSec=//p' job.service)
[ -n "$v" ] || fail "job.service has no RuntimeMaxSec= line"
us=$(systemd-analyze timespan "$v" 2>/dev/null | sed -n 's/^ *μs: //p')
[ "$us" = 300000000 ] || fail "RuntimeMaxSec=$v is $(systemd-analyze timespan "$v" 2>/dev/null | sed -n 's/^ *Human: //p'), not 5 minutes"
echo right
