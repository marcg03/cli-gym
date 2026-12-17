#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ "$(git rev-list --count HEAD)" = 2 ] || fail "the history changed: only stage, don't commit"
[ "$(git rev-parse :app.ini 2>/dev/null)" = "$(git rev-parse v1:app.ini)" ] || fail "the staged app.ini is not the one of v1"
[ "$(cat app.ini)" = "$(printf '[server]\nport = 9000\nworkers = 16\ncache = on\nlog = debug')" ] || fail "your edits in app.ini are lost: gym restart"
echo right
