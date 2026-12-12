#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(sort out.txt 2>/dev/null)" = "$(nixos-container list | sort)" ] || fail "out.txt does not list the containers"
echo right
