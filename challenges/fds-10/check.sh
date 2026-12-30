#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

for f in server.sh rotate.sh; do
  cmp -s "$f" "$CHALLENGE/start/$f" || fail "$f changed: the fix belongs in start.sh"
done
# Start and rotate in a folder of its own, so your running server isn't touched.
work=$(mktemp -d)
trap 'kill "$(cat "$work/server.pid" 2>/dev/null)" 2>/dev/null; rm -rf "$work"' EXIT
cp start.sh server.sh rotate.sh "$work/"
cd "$work" || exit 2
timeout 10 ./start.sh > /dev/null 2>&1
for _ in $(seq 50); do grep -qs '^request' app.log && break; sleep 0.1; done
grep -qs '^request' app.log || fail "after ./start.sh the server does not log to app.log"
./rotate.sh
for _ in $(seq 50); do [ -s app.log ] && break; sleep 0.1; done
[ -s app.log ] || fail "after ./rotate.sh the server no longer logs to app.log"
size=$(stat -c %s app.log)
[ "$size" -lt 10000 ] || fail "after ./rotate.sh, app.log is $size bytes at the server's next line"
echo right
