#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

r=$(ip route get 192.168.50.7 2>/dev/null)
case $r in *"via 10.9.0.254 dev dummy0"*) ;; *) fail "192.168.50.7 is not routed via 10.9.0.254 on dummy0: $r" ;; esac
echo right
