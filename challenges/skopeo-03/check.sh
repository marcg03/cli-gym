#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

podman image exists localhost/gym-app:copied || fail "podman has no localhost/gym-app:copied"
echo right
