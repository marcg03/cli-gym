#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

grep -qE "busctl|dbus-send|gdbus" /root/.bash_history 2>/dev/null || fail "you did not call D-Bus yourself (busctl, dbus-send or gdbus)"
systemctl is-active --quiet greeter || fail "greeter is $(systemctl is-active greeter)"
echo right
