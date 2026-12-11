#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(findmnt -n -o FSTYPE /srv/ovl/merged)" = overlay ] || fail "/srv/ovl/merged is not an overlay"
[ "$(cat /srv/ovl/merged/app.conf)" = port=8080 ] || fail "patch's app.conf does not win"
[ -e /srv/ovl/merged/base.txt ] || fail "base's files don't show"
touch /srv/ovl/merged/.gym-probe 2>/dev/null && fail "the overlay is writable"
true
echo right
