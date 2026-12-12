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
got=$(load proj 'echo "$VIRTUAL_ENV"')
case $got in "$PWD"/proj/.direnv/python-3*) ;; *) fail "VIRTUAL_ENV inside proj/ is \"$got\", not a venv under proj/.direnv";; esac
py=$(load proj 'command -v python')
[ "$py" = "$got/bin/python" ] || fail "python inside proj/ is $py, not the venv's"
echo right
