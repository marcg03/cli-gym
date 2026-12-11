#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
run() { /root/as-alice "$@" 2>/dev/null; }
[ "$(run id -u)" = "$(id -u alice)" ] || fail "the command does not run as alice"
[ "$(run id -g)" = "$(id -g alice)" ] || fail "the command's gid is $(run id -g), not alice's ($(id -g alice))"
[ "$(run id -G | tr ' ' '\n' | sort)" = "$(id -G alice | tr ' ' '\n' | sort)" ] || fail "the command's groups are $(run id -G), not alice's ($(id -G alice))"
run cat /srv/root-only.txt >/dev/null && fail "the command can still read /srv/root-only.txt"
echo right
