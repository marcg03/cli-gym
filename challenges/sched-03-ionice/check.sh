#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

ionice -p $(systemctl show -p MainPID --value worker) | grep -q '^idle' || fail "worker's I/O class is $(ionice -p $(systemctl show -p MainPID --value worker))"
echo right
