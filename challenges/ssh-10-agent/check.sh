#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -S /tmp/agent.sock ] || fail "no agent on /tmp/agent.sock"
l=$(SSH_AUTH_SOCK=/tmp/agent.sock ssh-add -l 2>&1)
echo "$l" | grep -qF "$(ssh-keygen -lf id_ana.pub | cut -d' ' -f2)" || fail "id_ana is not in the agent"
echo right
