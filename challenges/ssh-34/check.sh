#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
grep -q '^\[localhost\]:2222 ' ~/.ssh/known_hosts || fail "known_hosts has no entry for localhost port 2222"
ssh -p 2222 ops@localhost true 2>/dev/null || fail "ssh -p 2222 ops@localhost still refuses the server"
echo right
