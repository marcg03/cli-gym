#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
w=$(mktemp -d); trap 'rm -rf "$w"' EXIT
mkdir "$w/lib"
cp ./*.c ./*.h "$w" 2>/dev/null
cp --no-preserve=mode "$CHALLENGE/start/build.sh" "$CHALLENGE/start/save.h" "$w"
cp --no-preserve=mode "$CHALLENGE/start/save.c" "$w/lib"
cd "$w" || exit 1
gcc -shared -fPIC -I. -o lib/libsave.so lib/save.c || exit 2
sh build.sh >err 2>&1 || fail "main.c does not build with the original build.sh: $(grep -m1 -oE '(error:|multiple definition|undefined reference).*' err)"
nm -D --undefined-only game | grep -qw save_score || fail "main.c no longer saves with the library"
out=$(./game 2>&1)
[ -s save.txt ] || fail "save.txt is still empty"
[ "$(cat save.txt)" = "score 42" ] || fail "save.txt holds: $(head -c 300 save.txt)"
nm -D --defined-only game | grep -q ' T write$' && fail "the library still calls the write in main.c"
grep -q saved <<<"$out" || fail "./game no longer says saved: $out"
echo right
