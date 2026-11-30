#!/usr/bin/env bash
[ -f letter.txt ] || { echo "failed: letter.txt does not exist yet"; exit 1; }
cmp -s letter.txt "$CHALLENGE/letter.txt" || { echo "failed: letter.txt is not the decrypted letter"; exit 1; }
echo "right"
