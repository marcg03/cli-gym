#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(loginctl show-user alice -p Linger --value 2>/dev/null)" = yes ] || [ -e /var/lib/systemd/linger/alice ] || fail "lingering is not on for alice"
echo right
