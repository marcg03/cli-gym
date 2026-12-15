#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
list=$(curl -s -H 'X-Api-Key: k3y' http://127.0.0.1:8080/api/items) || fail "the server doesn't answer: gym restart"
grep -q '"drill"' <<< "$list" && fail "item 3 (drill) is still there"
for n in hammer saw level; do grep -q "\"$n\"" <<< "$list" || fail "$n is gone too: gym restart and try again"; done
echo right
