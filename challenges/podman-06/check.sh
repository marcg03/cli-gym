#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(podman inspect -f '{{.State.Running}}' web 2>/dev/null)" = true ] || fail "no container web is running"

podman exec web touch /gym-probe 2>/dev/null && fail "web can write its root"
true
echo right
