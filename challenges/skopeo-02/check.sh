#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ -f /root/oci/index.json ] && [ -f /root/oci/oci-layout ] || fail "/root/oci is not an OCI layout"
skopeo inspect oci:/root/oci:gym-app:1 >/dev/null 2>&1 || fail "/root/oci has no image tagged gym-app:1"
echo right
