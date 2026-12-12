#!/usr/bin/env bash
# Runs in /root (the self-test: another folder). Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
# What a new login shell in this home folder sees.
login() { (env -i HOME="$PWD" PATH="$PATH" TERM=dumb bash -lic "$1" 2>/dev/null); }

case $(login 'type -t sudo') in
  alias) fail "sudo is still an alias in a login shell" ;;
  function) fail "sudo is a function in a login shell" ;;
esac
p=$(login 'command -v sudo')
case $p in "$PWD"/*) fail "a login shell finds sudo at $p" ;; esac
[ -e .cache/.b/sudo ] && fail "the fake is still in ~/.cache/.b"
[ "$(login 'type -t ll')" = alias ] || fail "keep the ll alias"
login 'echo "$PATH"' | tr ':' '\n' | grep -qx "$PWD/.local/bin" || fail "keep ~/.local/bin in PATH"
echo right
