#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

pamtester login carol acct_mgmt >/dev/null 2>&1 && fail "login still lets carol in"
for u in alice bob root; do
  pamtester login $u acct_mgmt >/dev/null 2>&1 || fail "login refuses $u too"
done
echo carol | pamtester login carol authenticate >/dev/null 2>&1 \
  || fail "carol's password is refused: refuse her in the account step, not auth"
echo right
