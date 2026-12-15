#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -f "$HOME/.config/procps/toprc" ] || fail "no top settings were saved"
pid_of() { pgrep -f "/tmp/zoo/$1" | head -1; }
rows() { awk '/^ *PID /{p=1; next} p && NF' "${1:-out.txt}"; }
# What top shows now with your saved settings, as plain text.
top -b -n 1 -w 512 > /tmp/.top-now 2>&1 || fail "top did not run: $(head -1 /tmp/.top-now)"
start=$(date +%s%N)
top -b -n 2 > /dev/null
ms=$(( ($(date +%s%N) - start) / 1000000 ))
[ "$ms" -lt 2000 ] || fail "two updates took $ms ms: the delay is still long"
echo right
