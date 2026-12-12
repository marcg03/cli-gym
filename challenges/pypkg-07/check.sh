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

  [ -f env.nix ] || fail "env.nix does not exist yet"
  [ -x "$(real result/bin/python)" ] || fail "result has no bin/python (nix-build env.nix)"
  [ "$(cat out.txt 2>/dev/null)" = "report uses requests 2" ] || fail "out.txt is not what report.py prints"
echo right
