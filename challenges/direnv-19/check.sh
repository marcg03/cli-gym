#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
# What CMD prints inside DIR, as direnv loads it (direnv's own lines dropped).
load() {
  local got
  if ! got=$(direnv exec "$1" sh -c "$2" 2>&1); then
    echo "failed: direnv won't load $1/.envrc:"; echo "$got" | sed 's/^/  /'; exit 1
  fi
  echo "$got" | grep -v -e '^direnv:' -e '^nix-direnv:' | tail -n 1
}
[ -f site/.envrc ] || fail "site/.envrc does not exist"
orig=$(cat site/flake.nix)
reload() { (cd site && _nix_direnv_force_reload=1 direnv exec . true) >/dev/null 2>&1; }
trap 'printf "%s\n" "$orig" > site/flake.nix; reload' EXIT
reload
got=$(load site 'echo "$RUST_LOG"')
[ "$got" = info ] || fail "RUST_LOG inside site/ is \"$got\", not the dev shell's"
sleep 1
sed -i 's/RUST_LOG = "info"/RUST_LOG = "debug"/' site/flake.nix
got=$(load site 'echo "$RUST_LOG"')
[ "$got" = info ] || fail "after an edit to flake.nix, nix-direnv rebuilt the shell by itself"
[ -x site/.direnv/bin/nix-direnv-reload ] || fail "site/.direnv/bin/nix-direnv-reload is missing"
(cd site && bash .direnv/bin/nix-direnv-reload) >/dev/null 2>&1
got=$(load site 'echo "$RUST_LOG"')
[ "$got" = debug ] || fail "nix-direnv-reload didn't rebuild the shell (RUST_LOG=$got)"
echo right
