#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
# -F: read ~/.ssh/config even where the passwd home is elsewhere (self-test).
g=$(ssh -F ~/.ssh/config -G git.gym 2>/dev/null)
grep -qx 'identitiesonly yes' <<< "$g" || fail "ssh -G git.gym still says identitiesonly no"
[ "$(grep '^identityfile ' <<< "$g")" = "identityfile ~/.ssh/id_git" ] || fail "git.gym should use ~/.ssh/id_git and no other key file"
ssh -F ~/.ssh/config -G other.gym 2>/dev/null | grep -qx 'identitiesonly no' || fail "other hosts should keep offering every key"
echo right
