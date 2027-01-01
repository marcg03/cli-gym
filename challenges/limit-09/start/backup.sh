#!/bin/sh
# Stands in for a real backup. note-run saves how it was started, for gym check.
PATH=$PATH:/run/current-system/sw/bin    # a service only gets systemd's own
note-run backup
echo "backing up $PWD"
exec sleep infinity
