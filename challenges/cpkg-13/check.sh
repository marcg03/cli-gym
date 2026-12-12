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

  b=$(real result/bin/fill)
  [ -x "$b" ] || fail "result/bin/fill is missing (nix-build)"
  out=$("$b" 2>&1) && fail "result/bin/fill runs without an ASan report"
  echo "$out" | grep -q 'heap-buffer-overflow' || fail "result/bin/fill is not built with AddressSanitizer"
  echo "$out" | grep -q 'fill.c:5' || fail "the ASan report does not name fill.c:5 (symbols or -g missing)"
  nm "$b" | grep -q __ubsan || fail "result/bin/fill is not built with UBSan"
echo right
