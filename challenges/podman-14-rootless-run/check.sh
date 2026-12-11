#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(su - alice -c "podman inspect -f '{{.State.Running}}' web" 2>/dev/null)" = true ] || fail "alice runs no container web"
ps -o user= -C sleep | grep -q alice || fail "the container's sleep does not run as alice"
echo right
