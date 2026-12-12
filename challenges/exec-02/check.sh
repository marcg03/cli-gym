#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(runuser -u alice -- /opt/bin/id -u)" = 0 ] || fail "alice still gets $(runuser -u alice -- /opt/bin/id -u)"
echo right
