#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
# -F: read ~/.ssh/config even where the passwd home is elsewhere (self-test).
get() { ssh -F ~/.ssh/config -G "$1" 2>/dev/null | awk -v k="$2" '$1 == k {print $2}'; }
[ "$(get prod user)" = deploy ] || fail "ssh -G prod still says user $(get prod user)"
[ "$(get prod hostname)" = 10.0.4.20 ] || fail "prod lost its HostName"
[ "$(get build user)" = root ] || fail "build should still use root, not $(get build user)"
[ "$(get build hostname)" = 10.0.7.5 ] || fail "build lost its HostName"
[ "$(get other.gym user)" = root ] || fail "other hosts should still use root"
[ "$(get prod serveraliveinterval)" = 30 ] || fail "ServerAliveInterval 30 should still apply to every host"
echo right
