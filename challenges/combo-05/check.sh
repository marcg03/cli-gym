#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
alive() { [ "$(pgrep -cxf "python3 /tmp/hold $1.*")" = 1 ]; }
alive metrics || fail "metrics (port 8081) was stopped too: gym restart"
alive probe || fail "probe, a client connected to 8080, was stopped too: gym restart"
! lsof -t -i :8080 -s TCP:LISTEN > /dev/null 2>&1 || fail "something still listens on 8080"
echo right
