#!/usr/bin/env bash
[ -f entry.txt ] || { echo "failed: entry.txt does not exist yet"; exit 1; }
got=$(tr -d '[:space:]' < entry.txt); got=${got%.gpg}
[ "$got" = "$(cat "$CHALLENGE/expected")" ] && { echo "right"; exit 0; }
echo "failed: $got is not the entry with port 2222"; exit 1
