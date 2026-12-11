#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(findmnt -n -o PROPAGATION /srv/data)" = private ] || fail "/srv/data is not private"
[ "$(findmnt -n -o PROPAGATION /)" = shared ] || fail "/ changed too"
echo right
