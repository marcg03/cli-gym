#!/usr/bin/env bash
fail() { echo "failed: $1"; exit 1; }
[ -L current ] || fail "current is not a symbolic link"
[ "$(readlink current)" = v2 ] || fail "current points to $(readlink current), not v2"
[ -e v1/v2 ] && fail "v1/v2 exists: ln followed the old link into v1"
echo right
