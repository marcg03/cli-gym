#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
g=$(ssh -F .ssh/config -G build 2>&1) || fail "$g"
echo "$g" | grep -qx 'hostname 10.0.7.5' || fail "build does not go to 10.0.7.5"
echo "$g" | grep -qx 'port 2200' || fail "the port is not 2200"
echo "$g" | grep -qx 'user ci' || fail "the user is not ci"
echo "$g" | grep -q '^identityfile .*/\.ssh/id_ci$' || fail "the key is not ~/.ssh/id_ci"
echo right
