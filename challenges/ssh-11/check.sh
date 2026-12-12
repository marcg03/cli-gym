#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -f id_ana-cert.pub ] || fail "id_ana-cert.pub is missing"
l=$(ssh-keygen -Lf id_ana-cert.pub) || fail "not a certificate"
echo "$l" | grep -q 'Key ID: "ana"' || fail "the key ID is not ana"
echo "$l" | grep -A1 'Principals:' | tail -n 1 | grep -qx '[[:space:]]*ana' || fail "the principals are not just ana"
echo "$l" | grep -qF "$(ssh-keygen -lf ca.pub | cut -d' ' -f2)" || fail "not signed by ca"
echo "$l" | grep -q 'Valid: forever' && fail "set a validity"
echo right
