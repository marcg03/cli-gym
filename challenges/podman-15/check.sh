#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

ls /etc/containers/systemd/*.container >/dev/null 2>&1 || fail "there is no Quadlet .container file"
systemctl is-active --quiet web || fail "the service web is not active"
podman ps --format '{{.Command}}' | grep -q 'sleep 1000' || fail "no container runs sleep 1000"
echo right
