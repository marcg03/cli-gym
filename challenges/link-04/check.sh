#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
w=$(mktemp -d); trap 'rm -rf "$w"' EXIT
cp ./*.c ./*.h "$w" 2>/dev/null
cp --no-preserve=mode "$CHALLENGE/start/build.sh" "$w"
cd "$w" || exit 1
sh build.sh >err 2>&1 || fail "it does not build with the original build.sh: $(grep -m1 -oE '(error:|multiple definition|undefined reference).*' err)"
out=$(./game 2>&1)
[ "$out" = "score 10" ] || fail "./game prints: $out"
echo '#include "score.h"' > only.c
gcc -c only.c 2>/dev/null || fail "score.h does not compile on its own"
nm only.o | grep -q ' [BDC] score$' && fail "score.h still defines score in every file that includes it"
echo right
