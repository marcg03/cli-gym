#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -x hosts.py ] || fail "hosts.py is not executable"
head -n 1 hosts.py | grep -q '^#!.*\<nix-shell$' || fail "hosts.py's first line doesn't run nix-shell"
out=$(./hosts.py 2>&1) || { echo "failed: ./hosts.py fails:"; echo "$out" | tail -n 5 | sed 's/^/  /'; exit 1; }
[ "$(echo "$out" | tail -n 3 | tr '\n' ' ')" = "hetzner-cx23 10.10.0.1 lenovo-loq 10.10.0.2 thinkpad-x230 10.10.0.3 " ] || fail "./hosts.py doesn't print the inventory"
echo right
