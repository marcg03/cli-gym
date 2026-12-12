#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
export PKG_CONFIG_PATH=$PWD/deps/lib/pkgconfig
[ "$(pkg-config --modversion geo 2>/dev/null)" = 1.2 ] || fail "pkg-config does not find geo 1.2"
t=$(mktemp -d); cd "$t"
gcc "$OLDPWD/app.c" $(pkg-config --cflags --libs geo) -o app 2>/dev/null || { rm -rf "$t"; fail "app.c does not build with geo's flags from pkg-config"; }
out=$(./app); cd "$OLDPWD"; rm -rf "$t"
[ "$out" = 42 ] || fail "geo's flags from pkg-config do not define GEO_STATIC"
echo right
