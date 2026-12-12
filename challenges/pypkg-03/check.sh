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

  b=$(real result/bin/wc2)
  [ -x "$b" ] || fail "result has no bin/wc2 (nix-build)"
  grep -q buildPythonPackage textstats.nix || fail "textstats.nix does not use buildPythonPackage"
  if gym; then [ "$(echo one two three | "$b")" = 3 ] || fail "result/bin/wc2 does not count words"; fi
  true
echo right
