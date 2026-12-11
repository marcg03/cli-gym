#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ -f dump.sql.zst ] || fail "dump.sql.zst does not exist yet"
[ -f dump.sql ] || fail "dump.sql should still be there"
cmp -s dump.sql.zst <(zstd -q -19 -c dump.sql) || fail "dump.sql.zst was not made at the highest standard level"
echo right
