#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

case $(awk -F': ' '/^vendor_id/ { print $2; exit }' /proc/cpuinfo) in
  GenuineIntel) want=kvm_intel ;; AuthenticAMD) want=kvm_amd ;; *) want=unknown ;;
esac
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not name the KVM module for this CPU"
echo right
