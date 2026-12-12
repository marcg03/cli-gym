#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

jq -e '.ociVersion and .root.path == "rootfs"' /root/bundle/config.json >/dev/null 2>&1 || fail "/root/bundle/config.json is not an OCI runtime config"
echo right
