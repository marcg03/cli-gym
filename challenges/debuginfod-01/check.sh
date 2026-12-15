#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
pgrep -x debuginfod >/dev/null || fail "no debuginfod is running"
c=$(mktemp -d); trap 'rm -rf "$c"' EXIT
p=$(DEBUGINFOD_URLS=http://127.0.0.1:8002 DEBUGINFOD_CACHE_PATH=$c debuginfod-find debuginfo builds/walk 2>&1) || fail "debuginfod-find failed: $p"
echo right
