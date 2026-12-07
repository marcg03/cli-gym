#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
mkdir -p /tmp/osc7-check/sub
bash -c 'source ./cwd.sh; cd /tmp/osc7-check/sub; for c in "${PROMPT_COMMAND[@]}"; do eval "$c"; done' > /tmp/.out 2>/dev/null
grep -zqP '\x1b\]7;file://[^/]*/tmp/osc7-check/sub/?(\x07|\x1b\\)' /tmp/.out || fail "after cd, the prompt command should print OSC 7 with file://host/tmp/osc7-check/sub"
echo right
