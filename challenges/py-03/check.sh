#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -x .venv/bin/python ] || fail ".venv/bin/python does not exist"
[ -f .venv/pyvenv.cfg ] || fail ".venv is not a virtual environment"
echo right
