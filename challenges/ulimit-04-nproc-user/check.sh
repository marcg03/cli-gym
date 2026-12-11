#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
n=$(pgrep -c -u alice || true)
[ "$n" -lt 15 ] || fail "alice still has $n processes"
su - alice -c 'true | true' >/dev/null 2>&1 || fail "commands still fail in alice's shell"
[ "$(su - alice -c 'ulimit -u' 2>/dev/null)" = 20 ] || fail "keep alice's process limit at 20"
echo right
