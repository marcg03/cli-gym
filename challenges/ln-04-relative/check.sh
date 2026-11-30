#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -L bin/tool ] || fail "bin/tool is not a symbolic link"
[ "$(cat bin/tool 2>/dev/null)" = "echo tool" ] || fail "bin/tool points to $(readlink bin/tool), which is not scripts/tool.sh"
echo right
