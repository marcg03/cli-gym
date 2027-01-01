#!/bin/sh
# Stands in for a real build. note-run saves how it was started, for gym check.
[ -n "$TARGET" ] || { echo "TARGET is not set" >&2; exit 1; }
[ -e build.sh ] || { echo "no sources in $PWD" >&2; exit 1; }
PATH=$PATH:/run/current-system/sw/bin    # a service only gets systemd's own
note-run build
echo "building $TARGET in $PWD"
