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

  b=$(real result/bin/motd)
  if [ -n "${GYM_NIX_STORE:-}" ]; then
    [ "$("$b")" = "Authorized use only." ] || fail "result/bin/motd does not print the message (nix-build)"
  else  # the self-test's store is under a chroot, where the program can't look
    grep -q "$(readlink result)/share/motd/message.txt" "$b" || fail "result/bin/motd does not use its own share/motd"
  fi
  grep -q /usr/share/motd src/motd.c || fail "motd.c was edited (gym restart)"
echo right
