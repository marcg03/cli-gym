#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -f jobs.cron ] || fail "jobs.cron is missing"
l=$(grep -v '^ *#' jobs.cron | grep . | head -n 1)
set -f; set -- $l; set +f
[ "$1 $2 $3 $4" = "30 6 * *" ] || fail "the time fields are $1 $2 $3 $4"
case $5 in 1-5|mon-fri|MON-FRI|Mon-Fri|1,2,3,4,5) ;; *) fail "the weekday field is $5" ;; esac
[ "$6" = /usr/local/bin/backup ] || fail "the command is $6"
echo right
