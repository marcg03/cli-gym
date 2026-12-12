#!/usr/bin/env bash
[ -f tuta.txt ] || { echo "failed: tuta.txt does not exist yet"; exit 1; }
[ "$(cat tuta.txt)" = amber-wolf-14 ] || { echo "failed: tuta.txt does not hold the password of email/tuta"; exit 1; }
echo "right"
