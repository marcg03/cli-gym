#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
g=$(ssh -F .ssh/config -G inner 2>&1) || fail "$g"
echo "$g" | grep -qx 'hostname 10.1.0.9' || fail "inner does not go to 10.1.0.9"
echo "$g" | grep -qx 'proxyjump bastion' || fail "inner does not jump through bastion"
b=$(ssh -F .ssh/config -G bastion)
echo "$b" | grep -qx 'hostname 203.0.113.4' || fail "bastion does not go to 203.0.113.4"
echo "$b" | grep -qx 'user ops' || fail "bastion's user is not ops"
echo right
