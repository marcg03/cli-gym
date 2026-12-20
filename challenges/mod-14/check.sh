#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

b=/run/booted-system/kernel-modules/lib/modules/$(uname -r)/modules.builtin
want=$(while read -r m; do
  if [ -e "/sys/module/$m/initstate" ] || grep -q "/${m//_/[-_]}\.ko$" "$b"; then echo "$m"; fi
done < mods.txt)
got=$(bash ./loaded.sh 2>/dev/null)
[ "$got" = "$want" ] || fail "loaded.sh prints:
$got
expected:
$want"
echo right
