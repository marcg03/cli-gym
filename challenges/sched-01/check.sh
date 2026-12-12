#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(ps -o ni= -p $(systemctl show -p MainPID --value worker) | tr -d ' ')" = 15 ] || fail "worker's nice value is $(ps -o ni= -p $(systemctl show -p MainPID --value worker))"
echo right
