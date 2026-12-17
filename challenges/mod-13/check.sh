#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

b=/run/booted-system/kernel-modules/lib/modules/$(uname -r)/modules.builtin
want=$(for m in unix dummy ipv6 veth firmware_class; do
  if grep -q "/$m\.ko$" "$b"; then echo builtin; else echo loadable; fi
done)
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt is not five lines of builtin or loadable, in the order of the task"
echo right
