#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
case $(tmux show -sv extended-keys) in on|always) ;; *) fail "extended-keys is $(tmux show -sv extended-keys)" ;; esac
echo right
