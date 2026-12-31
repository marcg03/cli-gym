#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved. Runs used.sh on the drill's files, then on others.
fail() { echo "failed: $1"; exit 1; }
[ -f used.sh ] || fail "used.sh is missing"
w=$(mktemp -d); trap 'rm -rf "$w"' EXIT
cp --no-preserve=mode used.sh "$w/" && chmod +x "$w/used.sh" || fail "cannot copy used.sh"
cd "$w" || exit 1

try() { # wanted text, deploy text, expected output
  printf '%s\n' "$1" > wanted.txt
  printf '%s\n' "$2" > deploy.txt
  got=$(./used.sh 2>&1 < /dev/null)
  [ "$got" = "$3" ] && return
  echo "failed: used.sh is not right yet"
  echo "with this wanted.txt:"; sed 's/^/  /' wanted.txt
  echo "and this deploy.txt:"; sed 's/^/  /' deploy.txt
  echo "expected:"; sed 's/^/  /' <<< "$3"
  echo "got:"; sed 's/^/  /' <<< "$got"
  exit 1
}
try "$(cat "$CHALLENGE/start/wanted.txt")" "$(cat "$CHALLENGE/start/deploy.txt")" \
  $'restart: used\n--now: used\n--force: missing\n--quiet: used'
try $'--delete\n-v\nstop\n--count' $'rsync --delete a/ b/\ncount the files\nsystemctl stop web' \
  $'--delete: used\n-v: missing\nstop: used\n--count: missing'
echo right
