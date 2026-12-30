#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
w=$(mktemp -d); trap 'rm -rf "$w"' EXIT
cp --no-preserve=mode build.sh "$CHALLENGE/start/game.c" "$CHALLENGE/start/play.c" "$w"
cd "$w" || exit 1
sh build.sh >err 2>&1 && fail "build.sh still succeeds although nothing defines game_time"
grep -q 'undefined reference' err || fail "build.sh fails, but not because of the missing symbol: $(head -n 1 err)"
# With the variable defined, the same build.sh has to give a working game.so.
rm -f game.so
sed -i 's/^extern float game_time;/float game_time;/' game.c
sh build.sh >err 2>&1 || fail "build.sh fails even when nothing is missing: $(grep -m1 -oE '(error:|undefined reference).*' err)"
gcc -o play play.c
out=$(./play 2>&1)
[ "$out" = "played 1.5 s" ] || fail "with nothing missing, ./play prints: $out"
echo right
