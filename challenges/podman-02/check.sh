#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(cat out.txt 2>/dev/null)" = "hello from the image" ] || fail "out.txt does not hold /msg"
[ -z "$(podman ps -aq)" ] || fail "a container was left behind"
echo right
