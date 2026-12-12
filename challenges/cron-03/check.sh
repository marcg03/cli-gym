#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
c=$(crontab -l 2>/dev/null)
grep -q '[^\\]%' <<< "$c" && fail "a % is still unescaped"
grep -q '^0 2 \* \* \* pg_dump shop > /backup/shop-\$(date +\\%F)\.sql$' <<< "$c" || fail "the line changed in other ways"
echo right
