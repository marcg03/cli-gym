#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(podman image inspect --format '{{json .Config.Cmd}}' gym-app:1)
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold gym-app:1's Cmd as JSON"
echo right
