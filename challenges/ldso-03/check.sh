#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -s out.txt ] || fail "out.txt is empty"
want=$("$(patchelf --print-interpreter app)" --list ./app | awk '$2 == "=>" {print $3} $1 ~ /^\// {print $1}' | sort)
[ "$(cat out.txt)" = "$want" ] || fail "out.txt holds: $(head -c 300 out.txt)"
echo right
