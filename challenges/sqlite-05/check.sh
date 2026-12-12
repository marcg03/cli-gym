#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ "$(sqlite3 shop.db "SELECT name FROM cities ORDER BY name;" 2>/dev/null | tr "\n" " ")" = "Faro Lisbon Porto " ] || fail "the cities table does not hold the 3 cities"
echo right
