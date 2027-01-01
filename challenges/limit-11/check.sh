#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

for n in dump pack; do
  [ -e /run/$n ] || fail "$n.sh has not run yet"
  u=$(sed -n 's/^unit=//p' /run/$n) m=$(sed -n 's/^MemoryMax=//p' /run/$n.unit)
  [ "$m" = 209715200 ] || fail "$n.sh ran in $u, with a memory limit of $m"
done
[ "$(grep ^unit= /run/dump)" = "$(grep ^unit= /run/pack)" ] || fail "each had a limit of its own, not one together"
echo right
