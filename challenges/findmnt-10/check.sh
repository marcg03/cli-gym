#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ -s out.json ] || fail "out.json is empty"
jq -e . out.json >/dev/null 2>&1 || fail "out.json is not JSON"
[ "$(jq -S . out.json)" = "$(findmnt -J /scratch | jq -S .)" ] || fail "out.json is not findmnt's JSON for /scratch"
echo right
