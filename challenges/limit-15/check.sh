#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

for n in build test; do [ -e /run/$n ] || fail "$n.sh has not run yet"; done
prop() { sed -n "s/^$1=//p" /run/test.unit; }
[ "$(grep ^unit= /run/build)" = "$(grep ^unit= /run/test)" ] || fail "build.sh and test.sh ran in two different units"
[[ $(prop Id) = *.scope ]] || fail "they ran in $(prop Id)"
[ "$(prop MemoryMax)" = 209715200 ] || fail "the memory limit was $(prop MemoryMax)"
[ "$(prop OOMPolicy)" = continue ] || fail "if one command is killed for memory, systemd does this to the rest: $(prop OOMPolicy)"
echo right
