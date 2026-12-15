#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
for f in app.conf base.conf; do
  [ -L "export/$f" ] && fail "export/$f is still a symlink"
  [ -f "export/$f" ] || fail "export/$f is missing"
done
[ "$(cat export/base.conf)" = base=1 ] || fail "export/base.conf has the wrong content"
[ "$(cat export/app.conf)" = app=1 ] || fail "export/app.conf has the wrong content"
echo right
