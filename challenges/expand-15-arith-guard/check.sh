#!/usr/bin/env bash
# Runs your run.sh (with the drill's own flush.sh) on a queue of 4 jobs and
# on one of 12. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -f run.sh ] || fail "run.sh is missing"
t=$(mktemp -d); trap 'rm -rf "$t"' EXIT
try() {
  mkdir "$t/$1"; cp run.sh "$t/$1/"; cp --no-preserve=mode "$CHALLENGE/start/flush.sh" "$t/$1/"
  seq -f 'job%g' "$1" > "$t/$1/queue.txt"
  (cd "$t/$1" && bash run.sh >/dev/null 2>&1)
}
try 4
[ -s "$t/4/sent.txt" ] && fail "with 4 jobs it still sent $(wc -l < "$t/4/sent.txt") of them"
[ "$(wc -l < "$t/4/queue.txt")" = 4 ] || fail "with 4 jobs the queue no longer holds 4"
try 12
[ "$(wc -l < "$t/12/sent.txt" 2>/dev/null)" = 12 ] || fail "with 12 jobs it didn't send all 12"
grep -qx flushed "$t/12/log.txt" 2>/dev/null || fail "with 12 jobs it sent them but didn't log flushed"
echo right
