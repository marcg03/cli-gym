#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ -e 1 ] && fail "the stray file 1 is still there"
grep -q 'permission denied' backup.log 2>/dev/null || fail "backup.log has no error line yet"
grep -q 'backup done' backup.log || fail "backup.log lacks the normal output"
# run.sh itself must be right: run a copy in an empty folder.
work=$(mktemp -d); trap 'rm -rf "$work"' EXIT
cp --no-preserve=mode run.sh backup "$work/" && chmod +x "$work/run.sh" "$work/backup"
(cd "$work" && ./run.sh </dev/null >/dev/null 2>"$work/.screen") || true
[ -e "$work/1" ] && fail "run.sh still makes a file named 1"
[ -s "$work/.screen" ] && fail "run.sh still prints errors on the screen"
[ "$(cat "$work/backup.log")" = "$(printf 'copied 412 files\nskipped photos/raw: permission denied\nbackup done')" ] \
  || fail "run.sh does not save all three lines, in order, to backup.log"
echo right
