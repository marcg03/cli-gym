#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
t() {
  b=$(printf %s "$1" | base64 -w0)
  bash copy.sh "$1" < /dev/null 2>/dev/null | grep -zqP "\\x1b\\]52;[cps0-7]*;\\Q$b\\E(\\x07|\\x1b\\\\)" || fail "bash copy.sh '$1' should print OSC 52 with '$1' in base64"
}
t hello
t 'two words, and more: 42'
echo right
