#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(findmnt -n -o FSTYPE /srv/ovl/merged)" = overlay ] || fail "/srv/ovl/merged is not an overlay"
findmnt -n -o OPTIONS /srv/ovl/merged | grep -q 'upperdir=/srv/ovl/upper' || fail "the upper layer is not /srv/ovl/upper"
[ "$(cat /srv/ovl/merged/app.conf)" = port=80 ] || fail "the lower layer's files don't show"
echo right
