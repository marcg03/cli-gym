#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

su alice -s /bin/sh -c 'systemctl restart greeter.service' </dev/null >/dev/null 2>&1 || fail "alice can't restart greeter"
su alice -s /bin/sh -c 'systemctl restart systemd-tmpfiles-clean.service' </dev/null >/dev/null 2>&1 && fail "alice may restart other units too"
true
echo right
