#!/usr/bin/env bash
fail() { echo "failed: $1"; exit 1; }
[ -s cron.txt ] || fail "cron.txt does not exist yet"
read -r a b c d e f < cron.txt
[ -z "$f" ] || fail "only the five time fields, no command"
num() { case $1 in ''|*[!0-9]*) echo "$1";; *) echo $((10#$1));; esac; }
got="$(num "$a") $(num "$b") $(num "$c") $(num "$d") $(num "$e")"
[ "$got" = "15 4 1 * *" ] || fail "cron.txt has: $got"
echo right
