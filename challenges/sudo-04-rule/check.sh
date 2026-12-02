#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

su alice -s /bin/sh -c 'sudo -n /run/current-system/sw/bin/systemctl restart greeter' </dev/null >/dev/null 2>&1 \
  || fail "alice can't run sudo systemctl restart greeter without a password"
su alice -s /bin/sh -c 'sudo -n true' </dev/null >/dev/null 2>&1 && fail "alice may run other commands too"
visudo -c >/dev/null 2>&1 || fail "visudo -c finds errors in sudoers"
true
echo right
