#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -f jobs.cron ] || fail "jobs.cron is gone"
crontab -l 2>/dev/null | grep -q old-backup && fail "the old crontab is still installed"
diff <(crontab -l 2>/dev/null) jobs.cron >/dev/null || fail "root's crontab is not the same as jobs.cron"
echo right
