#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -d /srv/ci ] || fail "/srv/ci is gone"
bad=$(find /srv/ci \( ! -uid 2000 -o ! -gid 2000 \) | head -1)
[ -z "$bad" ] || fail "$bad is not owned by 2000:2000"
echo right
