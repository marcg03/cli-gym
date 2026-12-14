#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
l=$(crontab -l 2>/dev/null | grep -v '^ *#' | grep .)
[ -n "$l" ] || fail "root's crontab has no job left"
[ "$(wc -l <<< "$l")" = 1 ] || fail "root's crontab should have one job"
set -f; set -- $l; set +f
[ "$1 $2 $3 $4 $5" = "30 6 * * 1-5" ] || fail "the time fields changed: $1 $2 $3 $4 $5"
[ "$6" != root ] || fail "cron would still run \"root\" as the command"
[ "$6" = /usr/local/bin/backup ] && [ $# = 6 ] || fail "the command is ${*:6}"
echo right
