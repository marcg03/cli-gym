#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

getcap /root/server | grep -q cap_net_bind_service || fail "server has no cap_net_bind_service (see getcap)"
getcap /root/server | grep -qE '=[ie]*e[ip]*p|=ep|\+ep' || fail "the capability is not effective and permitted (ep)"
echo right
