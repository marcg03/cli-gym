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

  b=$(real result/bin/pretty)
  [ -x "$b" ] || fail "result has no bin/pretty (nix-build)"
  grep -q 'jq -c' src/pretty.sh || fail "pretty.sh was edited (gym restart)"
  grep -q "$(nix eval --raw --impure --expr '(import <nixpkgs> { }).jq.outPath' 2>/dev/null)" "$b" || fail "result/bin/pretty does not put nixpkgs' jq on its PATH"
  if gym; then [ "$(env PATH=/nonexistent "$b" 2>&1)" = '{"tool":"pretty","ok":true}' ] || fail "result/bin/pretty does not run without jq installed"; fi
  true
echo right
