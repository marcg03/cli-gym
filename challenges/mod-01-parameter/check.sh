#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ -d /sys/module/mac80211_hwsim ] || fail "mac80211_hwsim is not loaded (see lsmod)"
n=$(cat /sys/module/mac80211_hwsim/parameters/radios)
[ "$n" = 4 ] || fail "mac80211_hwsim is loaded with radios=$n"
phys=$(ls /sys/class/ieee80211 | wc -l)
[ "$phys" = 4 ] || fail "there are $phys radios (see iw phy), not 4"
echo right
