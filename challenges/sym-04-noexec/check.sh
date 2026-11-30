#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

/data/run.sh >/dev/null 2>&1 || fail "/data/run.sh still does not run"
echo right
