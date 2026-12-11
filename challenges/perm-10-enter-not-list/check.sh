#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
runuser -u alice -- cat /srv/vault/key.txt >/dev/null 2>&1 || fail "alice can't open /srv/vault/key.txt"
runuser -u alice -- ls /srv/vault >/dev/null 2>&1 && fail "alice can still list /srv/vault"
runuser -u alice -- touch /srv/vault/new 2>/dev/null && fail "alice can create files in /srv/vault"
[ "$(stat -c %a /srv/vault/key.txt)" = 644 ] || fail "leave key.txt itself as it was (644)"
echo right
