#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

# The script without comments, redirections, and lines that are only exec.
bare() { sed -E 's/^[[:space:]]*#.*//; s/[[:space:]]#.*//; s/[0-9]*[<>]+(&[0-9-]+|[[:space:]]*[^[:space:];&|]+)//g; s/^[[:space:]]*exec[[:space:]]*$//' "$1" | tr -s '[:space:];' '\n' | grep .; }
[ "$(bare ship.sh)" = "$(bare "$CHALLENGE/start/ship.sh")" ] || fail "ship.sh changed in more than its redirections"

work=$(mktemp -d)
trap 'kill "$pid" 2>/dev/null; rm -rf "$work"' EXIT
cp ship.sh "$work/"; cp "$CHALLENGE/start/send" "$CHALLENGE/start/app.log" "$work/"
chmod u+w,+x "$work"/*
chmod -x "$work/app.log"
cd "$work" || exit 2
./ship.sh > /dev/null 2>&1 &
pid=$!
# Wait until the last line of app.log was sent, then one more round.
sent() { for _ in $(seq 50); do [ "$(tail -n 1 sent.log 2>/dev/null)" = "$(tail -n 1 app.log)" ] && break; sleep 0.1; done; sleep 1.3; }
sent
cmp -s app.log sent.log || fail "the first rounds don't send the log exactly once"
printf 'request 4 ok\nrequest 5 failed\n' >> app.log; sent
echo 'request 6 ok' >> app.log; sent
cmp -s app.log sent.log || { echo "app.log:"; cat app.log; echo "sent.log:"; head -n 20 sent.log
  fail "after new lines, each line is not sent exactly once"; }
echo right
