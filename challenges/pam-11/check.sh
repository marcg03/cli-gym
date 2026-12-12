#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

before=0; [ -f /var/log/su.log ] && before=$(wc -l < /var/log/su.log)
gym-try-su alice bob bob >/dev/null || fail "alice can't su to bob any more"
gym-try-su root carol x >/dev/null || fail "root can't su to carol any more"
new=$(tail -n +$((before + 1)) /var/log/su.log 2>/dev/null)
[ -n "$new" ] || fail "su did not run su-log"
[ "$new" = "$(printf 'alice -> bob\nroot -> carol')" ] || {
  echo "new lines in /var/log/su.log:"; echo "$new"
  fail "expected one line per su: alice -> bob, then root -> carol"
}
echo right
