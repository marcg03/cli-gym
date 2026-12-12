#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
root=${GYM_NIX_ROOT:-${TMPDIR:-/tmp}/nix-root}
real() { l=${1%%/*}; rest=${1#"$l"}
  [ -L "$l" ] || { echo "failed: there is no $l link yet (nix-build)" >&2; kill $$; }
  echo "$root$(readlink "$l")$rest"; }
# In the gym the package runs; the self-test's store is under a chroot, where
# Python can't find its own files, so there only the files are checked.
gym() { [ -n "${GYM_NIX_STORE:-}" ]; }

  grep -q 'doCheck = false' default.nix && fail "that skips every test"
  [ -L result ] || fail "there is no result yet (nix-build)"
  nix log ./result 2>/dev/null | grep -q "2 passed" || fail "the build log does not show the other 2 tests passing"
echo right
