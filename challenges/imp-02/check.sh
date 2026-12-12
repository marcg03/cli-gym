#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

src=$(findmnt -no SOURCE /var/lib/app)
case $src in *"[/var/lib/app]"|*"[/persist/var/lib/app]"*) ;; *) fail "/var/lib/app is not bind-mounted from /persist (see findmnt)" ;; esac
[ "$(findmnt -no TARGET -T /persist/var/lib/app)" = /persist ] || fail "/persist/var/lib/app is not on /persist"
grep -q 'token=e1f0c2' /persist/var/lib/app/config 2>/dev/null || fail "the app's config is not in /persist/var/lib/app"
echo right
