#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
grep -q '[^\\]%' jobs.cron && fail "a % is still unescaped"
grep -q '^0 2 \* \* \* pg_dump shop > /backup/shop-\$(date +\\%F)\.sql$' jobs.cron || fail "the line changed in other ways"
echo right
