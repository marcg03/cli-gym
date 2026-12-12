#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
for f in passwd shadow group gshadow subuid subgid; do
  if [ -e /var/lib/gym/before/$f ]; then
    cmp -s /etc/$f /var/lib/gym/before/$f || fail "/etc/$f is not as it was before (diff /etc/$f with grep carol)"
  else
    grep -qs '^carol:' /etc/$f && fail "/etc/$f still has carol"
  fi
done
for p in /home/carol /var/spool/mail/carol /var/mail/carol; do
  [ -e "$p" ] && fail "$p is still there"
done
echo right
