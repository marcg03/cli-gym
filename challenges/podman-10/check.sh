#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(podman run --rm gym-app echo hi 2>/dev/null)" = hi ] || fail "podman run --rm gym-app echo hi still fails"
echo right
