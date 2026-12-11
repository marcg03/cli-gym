#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

gym-try-su bob alice alice >/dev/null || fail "su alice still refuses her password"
[ -z "$(faillock --user alice | grep ' V$')" ] || fail "faillock still has failures on record for alice"
echo right
