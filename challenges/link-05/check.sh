#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
w=$(mktemp -d); trap 'rm -rf "$w"' EXIT
[ -f level.h ] || fail "level.h does not exist yet"
cp ./*.c ./*.h "$w" 2>/dev/null
cp --no-preserve=mode "$CHALLENGE/start/build.sh" "$w"
cd "$w" || exit 1
sh build.sh >err 2>&1 || fail "it does not build: $(grep -m1 -oE '(error:|multiple definition|undefined reference).*' err)"
out=$(./game 2>&1)
[ "$out" = "speed 4.5" ] || fail "./game prints: $out"
for f in main.c level.c; do
  gcc -MM "$f" | grep -qw level.h || fail "$f does not include level.h"
  grep -qE '^[[:space:]]*extern\b.*\blevel\b' "$f" && fail "$f still has its own declaration of level"
done
# The header has to declare level, so that a definition of another type clashes.
printf '#include "level.h"\nchar *level;\n' > clash.c
gcc -fsyntax-only clash.c 2>/dev/null && fail "level.h does not declare level: a wrong type would still compile"
echo right
