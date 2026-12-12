#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
h=/home/carol
[ -d $h ] || fail "$h does not exist"
[ "$(stat -c %U:%G:%a $h)" = carol:users:700 ] || fail "$h is $(stat -c %U:%G:%a $h), not carol:users:700"
for f in .bashrc .config/gym/settings; do
  [ -f "$h/$f" ] || fail "$h/$f is missing (from /etc/skel)"
  cmp -s "$h/$f" "/etc/skel/$f" || fail "$h/$f differs from /etc/skel/$f"
  [ "$(stat -c %U "$h/$f")" = carol ] || fail "$h/$f is not owned by carol"
done
echo right
