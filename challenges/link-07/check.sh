#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
w=$(mktemp -d); trap 'rm -rf "$w"' EXIT
[ -s out.txt ] || fail "out.txt is empty"
[ "$(basename "$(cat out.txt)")" = libc.so.6 ] || fail "out.txt holds: $(head -c 300 out.txt)"
cp game.c "$w"
cp --no-preserve=mode "$CHALLENGE/start/build.sh" "$CHALLENGE/start/play.c" "$w"
cd "$w" || exit 1
sh build.sh >err 2>&1 || fail "game.c does not build with the original build.sh: $(grep -m1 -oE '(error:|multiple definition|undefined reference).*' err)"
gcc -o play play.c
out=$(./play 2>&1); rc=$?
[ "$rc" -lt 128 ] || fail "./play still crashes (exit status $rc)"
[ "$out" = "played 1.5 s" ] || fail "./play prints: $out"
echo right
