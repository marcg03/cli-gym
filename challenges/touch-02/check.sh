#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
[ "$(stat -c '%X %Y' build.out)" = "$(stat -c '%X %Y' build.stamp)" ] && { echo right; exit 0; }
echo "failed: build.out times: $(stat -c '%x / %y' build.out)"; exit 1
