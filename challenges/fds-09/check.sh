#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(cd "$CHALLENGE/start" && sh ./job.sh 2>&1)
work=$(mktemp -d); trap 'rm -rf "$work"' EXIT
cp nightly.sh "$work/"; cp "$CHALLENGE/start/job.sh" "$work/"; chmod u+w,+x "$work"/*.sh
(cd "$work" && ./nightly.sh > /dev/null 2>&1)
[ "$(cat "$work/job.log" 2>/dev/null)" = "$want" ] || fail "after ./nightly.sh, job.log does not hold the five lines in order"
(cd "$work" && ./nightly.sh > /dev/null 2>&1)
[ "$(cat "$work/job.log")" = "$want" ] || fail "a second ./nightly.sh does not start the log afresh"
[ "$(cat job.log 2>/dev/null)" = "$want" ] || fail "your job.log is not right yet: run ./nightly.sh"
echo right
