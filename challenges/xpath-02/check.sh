#!/usr/bin/env bash
fail() { echo "failed: $1"; exit 1; }
[ -L links/current ] || fail "links/current is not a symbolic link"
t=$(readlink links/current)
case $t in /*) fail "the target is absolute: $t";; esac
[ -e links/current ] || fail "links/current points to $t, which doesn't exist from links/"
[ "$(cd links/current && pwd -P)" = "$(cd releases/v2 && pwd -P)" ] || fail "links/current points to $t, not releases/v2"
echo right
