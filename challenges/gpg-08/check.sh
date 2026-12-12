#!/usr/bin/env bash
[ -f bad.txt ] || { echo "failed: bad.txt does not exist yet"; exit 1; }
got=$(tr -d '[:space:]' < bad.txt)
[ "$got" = "$(cat "$CHALLENGE/expected")" ] && { echo "right"; exit 0; }
echo "failed: $got is not the tampered mirror"; exit 1
