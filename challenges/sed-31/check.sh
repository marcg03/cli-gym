#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -L current.conf ] || fail "current.conf is no longer a symlink"
[ "$(readlink current.conf)" = releases/v2.conf ] || fail "current.conf points elsewhere now"
grep -qx 'level=debug' releases/v2.conf || fail "releases/v2.conf doesn't say level=debug"
grep -qx 'level=info' releases/v1.conf || fail "releases/v1.conf changed"
echo right
