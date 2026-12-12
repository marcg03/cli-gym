#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

cmp -s /srv/jail/bin/hello /srv/hello.orig || fail "/srv/jail/bin/hello was replaced"
[ "$(chroot /srv/jail /bin/hello 2>&1)" = "Hello, world!" ] || fail "chroot /srv/jail /bin/hello still fails"
echo right
