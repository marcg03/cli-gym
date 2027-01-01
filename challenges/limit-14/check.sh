#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

for n in web api; do
  [ -e /run/$n ] || fail "$n.sh has not run yet"
  s=$(sed -n 's/^Slice=//p' /run/$n.unit)
  [ "$s" = builds.slice ] || fail "$n.sh ran in $s"
  m=$(sed -n 's/^MemoryMax=//p' /run/$n.unit)
  [ "$m" = infinity ] || [ "$m" -ge 314572800 ] || fail "$n.sh had a lower limit of its own, $m"
done
m=$(systemctl show -p MemoryMax --value builds.slice)
[ "$m" = 314572800 ] || fail "builds.slice has a limit of $m"
echo right
