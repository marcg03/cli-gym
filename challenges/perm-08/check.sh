#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
want=$(find /srv -nouser | sort)
[ -n "$want" ] || fail "no files without an owner under /srv (this is a bug in the drill)"
[ "$(sort out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold exactly the paths under /srv whose owner has no account"
echo right
