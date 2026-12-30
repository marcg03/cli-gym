#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(podman inspect -f '{{.HostConfig.Memory}}' app)" = 134217728 ] || fail "app's limit is not 128 MiB anymore"
sleep 1
[ "$(podman inspect -f '{{.State.Running}}' app)" = true ] || fail "app is not running"
podman logs --tail 1 app 2>/dev/null | grep -qx 'cache ready: 67108864 bytes' || fail "app's cache is not half of its limit: $(podman logs --tail 1 app 2>&1)"
got=$(timeout -s KILL 10 podman run --rm --name gym-check --memory 80m -v /root/app:/app:ro gym-app:1 timeout 3 /app/start.sh 2>/dev/null | tail -1)
[ "$got" = "cache ready: 41943040 bytes" ] || fail "with a limit of 80 MiB, the script says: $got"
echo right
