#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(cat /tmp/serve.ok 2>/dev/null)" = 65534 ] || fail "serve has not bound port 80 as nobody"
getcap /root/serve 2>/dev/null | grep -q cap && fail "the file has capabilities"
true
echo right
