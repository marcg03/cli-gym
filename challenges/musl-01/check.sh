#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
for f in hello-glibc hello-musl; do
    [ -x $f ] || fail "no $f"
    readelf -lW $f | grep -q INTERP && fail "$f is not static"
    [ "$(./$f)" = hello ] || fail "$f prints: $(./$f 2>&1)"
done
strings hello-glibc | grep -q GLIBC || fail "hello-glibc is not built with glibc"
strings hello-musl | grep -q GLIBC && fail "hello-musl contains glibc"
[ $(stat -c %s hello-musl) -lt $(( $(stat -c %s hello-glibc) / 5 )) ] || fail "hello-musl should be far smaller"
echo right
