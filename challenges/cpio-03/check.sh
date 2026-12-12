#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ -f src.cpio ] || fail "src.cpio does not exist yet"
file src.cpio | grep -q 'SVR4 with no CRC' || fail "src.cpio is not in the format the kernel reads: $(file -b src.cpio)"
want=$(cd src && find . | sed 's|^\.|src|' | sort)
got=$(cpio -t --quiet < src.cpio | sort)
[ "$got" = "$want" ] || fail "src.cpio should hold src and every path under it"
echo right
