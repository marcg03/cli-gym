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

  grep -q 'mkDerivation\|<nixpkgs>' default.nix && fail "use builtins.derivation, not nixpkgs"
  [ "$(cat "$(real result)")" = hello ] || fail "result is not a file containing hello"
  [[ "$(readlink result)" == *-greeting ]] || fail "the derivation is not named greeting"
echo right
