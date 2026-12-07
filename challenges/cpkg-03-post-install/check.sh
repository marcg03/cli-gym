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

  grep -q installPhase default.nix && fail "default.nix writes an installPhase"
  [ -f "$(real result/share/man/man1/hello.1.gz)" ] || fail "result has no share/man/man1/hello.1.gz (nix-build; fixup gzips man pages)"
  [ -x "$(real result/bin/hello)" ] || fail "result/bin/hello is missing"
echo right
