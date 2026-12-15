#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -f "$HOME/.config/procps/toprc" ] || fail "no top settings were saved"
pid_of() { pgrep -f "/tmp/zoo/$1" | head -1; }
rows() { awk '/^ *PID /{p=1; next} p && NF' "${1:-out.txt}"; }
# What top shows now with your saved settings, as plain text.
top -b -n 1 -w 512 > /tmp/.top-now 2>&1 || fail "top did not run: $(head -1 /tmp/.top-now)"
res=$(rows /tmp/.top-now | awk -v p="$(pid_of indexer)" '$1==p {print $6}')
case $res in *m) ;; *) fail "RES of the indexer reads $res";; esac
echo right
