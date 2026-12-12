#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(blkid -s TYPE -o value /dev/vda)" = ext4 ] || fail "/dev/vda has no ext4 filesystem (see blkid)"
[ "$(blkid -s LABEL -o value /dev/vda)" = data ] || fail "the filesystem on /dev/vda is not labeled data"
echo right
