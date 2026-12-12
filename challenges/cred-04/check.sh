#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
rm -f /var/lib/deploy.ok
systemctl restart deploy >/dev/null 2>&1 || fail "systemctl start deploy still fails (journalctl -u deploy)"
[ -e /var/lib/deploy.ok ] || fail "deploy did not run its sudo step"
systemctl cat deploy | grep -q 'sudo -n' || fail "keep the command deploy runs"
echo right
