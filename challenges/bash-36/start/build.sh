#!/usr/bin/env bash
set -e
mkdir -p out
echo 1.4.2 > out/VERSION
cp out/VERSION out/VERSION.bak
ver=$(cat out/VERSION)
[ -n "$ver" ]
touch out/stamp
grep -q release out/VERSION
echo packaged > out/status
