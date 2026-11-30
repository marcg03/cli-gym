#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -f jobs.cron ] || fail "jobs.cron is missing"
l=$(grep -v '^ *#' jobs.cron | grep . | head -n 1)
set -f; set -- $l; set +f
case $1 in '*/15'|0-59/15|0,15,30,45) ;; *) fail "the minute field is $1" ;; esac
[ "$2 $3 $4 $5" = "* * * *" ] || fail "the other time fields are $2 $3 $4 $5"
[ "$6" = /usr/local/bin/sync ] || fail "the command is $6"
echo right
