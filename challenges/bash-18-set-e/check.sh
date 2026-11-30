#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

w=$(mktemp -d); trap 'rm -rf "$w"' EXIT
cp cleanup.sh "$w/" || fail "cleanup.sh is missing"
echo keep > "$w/main.o"
(cd "$w" && bash cleanup.sh >/dev/null 2>&1)
[ -e "$w/main.o" ] || fail "without a build folder, the script still deletes main.o"
mkdir "$w/build"; echo x > "$w/build/old.o"; echo keep > "$w/main.o"
(cd "$w" && bash cleanup.sh >/dev/null 2>&1)
[ -e "$w/build/old.o" ] && fail "with a build folder, the script should still delete build/old.o"
echo right
