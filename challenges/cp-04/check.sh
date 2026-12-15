#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -d backup ] || fail "backup doesn't exist"
for f in run.sh data.txt; do
  [ -f "backup/$f" ] || fail "backup/$f is missing"
  [ "$(stat -c '%a %Y' "site/$f")" = "$(stat -c '%a %Y' "backup/$f")" ] || fail "backup/$f has another mode or modification time than site/$f"
done
[ -L backup/current ] || fail "backup/current should be a symlink, like site/current"
echo right
