#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(podman inspect -f '{{.State.Running}}' web 2>/dev/null)" = true ] || fail "no container web is running"

[ "$(podman exec web awk '/^CapEff/ { print $2 }' /proc/self/status)" = 0000000000000000 ] || fail "web still has capabilities"
echo right
