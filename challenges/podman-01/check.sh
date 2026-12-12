#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

podman image exists localhost/gym-app:1 || fail "localhost/gym-app:1 is not in podman's images"
echo right
