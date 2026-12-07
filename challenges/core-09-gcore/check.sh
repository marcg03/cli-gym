#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
pgrep -x ticker >/dev/null || fail "ticker is not running any more"
ls core.ticker* >/dev/null 2>&1 || fail "no core.ticker* file in /root"
file core.ticker* | grep -q "core file.*from '/tmp/ticker\|core file.*from './ticker" || fail "core.ticker* is not a core of ticker: $(file core.ticker*)"
echo right
