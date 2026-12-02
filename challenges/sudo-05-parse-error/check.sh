#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

visudo -c >/dev/null 2>&1 || fail "visudo -c still finds an error"
grep -q '^%wheel ALL=(ALL) ALL' /etc/sudoers || fail "the %wheel rule is gone"
echo right
