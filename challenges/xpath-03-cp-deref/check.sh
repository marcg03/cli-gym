#!/usr/bin/env bash
fail() { echo "failed: $1"; exit 1; }
[ -d backup ] || fail "backup/ does not exist yet"
for f in db.conf web.conf; do
  [ -L backup/$f ] && fail "backup/$f is a symbolic link"
  [ -f backup/$f ] || fail "backup/$f is missing"
done
[ "$(cat backup/web.conf)" = port=80 ] || fail "backup/web.conf has the wrong content"
[ "$(cat backup/db.conf)" = host=db ] || fail "backup/db.conf has the wrong content"
echo right
