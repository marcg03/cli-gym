#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
grep -q 'BEGIN PGP SIGNATURE' release.tar.asc 2>/dev/null || fail "release.tar.asc is not an armored signature"
gpg -q --verify release.tar.asc release.tar 2>/dev/null || fail "it does not verify against release.tar"
echo right
