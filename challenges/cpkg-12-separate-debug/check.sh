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

  [ -x "$(real result/bin/square)" ] || fail "result/bin/square is missing (nix-build)"
  d=$(real result-debug) 2>/dev/null || fail "there is no result-debug"
  find "$d/lib/debug/.build-id" -name '*.debug' 2>/dev/null | grep -q . || fail "result-debug has no .build-id debug files"
echo right
