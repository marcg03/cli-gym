#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(podman run --rm gym-app:2 cat /built 2>/dev/null)" = yes ] || fail "gym-app:2 was not built from the Containerfile"
echo right
