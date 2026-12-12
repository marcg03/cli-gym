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
got=$(load proj 'echo "$VERSION"')
[ "$got" = 1.4.2 ] || fail "proj/.envrc doesn't load VERSION=1.4.2 any more"
t=$(mktemp -d "$PWD/.strict.XXXX"); trap 'rm -rf "$t"' EXIT
cp proj/VERSION "$t/"
for bad in 'false' 'echo "$GYM_NOT_SET"' 'cat no-such-file | sort'; do
  { cat proj/.envrc; echo "$bad"; echo 'export AFTER=1'; } > "$t/.envrc"
  direnv allow "$t" 2>/dev/null
  out=$(direnv exec "$t" sh -c 'echo "${AFTER:-}"' 2>/dev/null) && [ "$(echo "$out" | tail -n 1)" = 1 ] &&
    fail "a line '$bad' in proj/.envrc wouldn't stop the load"
done
echo right
