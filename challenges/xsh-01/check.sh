#!/usr/bin/env bash
fail() { echo "failed: $1"; exit 1; }
[ -f count.sh ] || fail "count.sh is gone"
[ -f servers.sh ] || fail "servers.sh is gone"
n=$(grep -c '^  ' servers.sh)
for sh in bash zsh; do
  got=$($sh count.sh 2>&1)
  [ "$got" = "$n" ] || fail "$sh count.sh prints '$got', not $n"
done
# Another list, so that a fixed number doesn't pass.
t=$(mktemp -d)
trap 'rm -rf "$t"' EXIT
cp count.sh "$t/"
printf 'servers=(\n  "alpha one"\n  beta\n  "gamma two three"\n)\n' > "$t/servers.sh"
for sh in bash zsh; do
  got=$(cd "$t" && $sh count.sh 2>&1)
  [ "$got" = 3 ] || fail "with a list of 3 servers, $sh count.sh prints '$got'"
done
echo right
