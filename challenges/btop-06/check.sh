#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
conf=$HOME/.config/btop/btop.conf
[ -f "$conf" ] || fail "btop saved no settings: did it quit with q?"
get() { sed -n "s/^$1 = //p" "$conf" | head -1 | tr -d '"'; }
pid_of() { pgrep -f "/tmp/zoo/$1" | head -1; }
[ "$(get proc_per_core)" = true ] || fail "CPU is still a share of the whole machine"
echo right
