#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
pid=$(pgrep -u alice -x sleep | head -1)
[ -n "$pid" ] || fail "alice's sleep is not running (gym restart)"
while [ "$(ps -o user= -p "$pid" | tr -d ' ')" != root ]; do pid=$(ps -o ppid= -p "$pid" | tr -d ' '); done
[ "$(cat out.txt 2>/dev/null)" = "$(ps -o comm= -p "$pid")" ] || fail "out.txt does not hold the name of the last root process above alice's sleep"
echo right
