#!/usr/bin/env bash
# Runs first.sh with sed as the only command on PATH, on server.log and on a file
# whose first line already starts with a number. Exit 0 = solved.
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
[ -f first.sh ] || { echo "failed: first.sh does not exist"; exit 1; }
sh=$(command -v sh)
mkdir "$work/bin"
ln -s "$(command -v sed)" "$work/bin/sed"
printf '%s\n' '305 users, 12 groups' 'no digits here' 'disk 7 at 91%' > "$work/other.txt"

# Compare what first.sh prints for the file $1 (called $2) with the number $3.
try() {
  got=$(PATH="$work/bin" "$sh" ./first.sh "$1" < /dev/null 2> "$work/err")
  [ "$got" = "$3" ] && return
  echo "failed: wrong output for $2"
  echo "  expected: $3"
  echo "  got:      ${got:-(nothing)}"
  sed 's/^/  /' "$work/err"
  exit 1
}
try "$CHALLENGE/start/server.log" server.log 8080
try "$work/other.txt" "another file, which starts with: 305 users, 12 groups" 305
echo "right"
