#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -f .ssh/id_gym ] && [ -f .ssh/id_gym.pub ] || fail "no key pair at ~/.ssh/id_gym"
read -r t _ c < .ssh/id_gym.pub
[ "$t" = ssh-ed25519 ] || fail "the key type is $t"
[ "$c" = marc@gym ] || fail "the comment is $c"
ssh-keygen -y -P '' -f .ssh/id_gym >/dev/null 2>&1 || fail "the key has a passphrase"
echo right
