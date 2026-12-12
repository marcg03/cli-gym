#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
root=${GYM_NIX_ROOT:-${TMPDIR:-/tmp}/nix-root}
# The real file behind a link into the store, such as result/bin/hello.
real() { l=${1%%/*}; rest=${1#"$l"}
  [ -L "$l" ] || { echo "failed: there is no $l link yet (nix-build)" >&2; kill $$; }
  echo "$root$(readlink "$l")$rest"; }

  [ -f debug.nix ] || fail "debug.nix does not exist yet"
  grep -q overrideAttrs debug.nix || fail "debug.nix does not use overrideAttrs"
  b=$(real result/bin/square)
  [ "$("$b")" = 49 ] || fail "result/bin/square does not run (nix-build debug.nix)"
  readelf -S "$b" | grep -q '\.debug_info' || fail "result/bin/square has no debug info"
  readelf --debug-dump=info "$b" 2>/dev/null | grep -q -- '-O0' || fail "result/bin/square is not built with -O0"
echo right
