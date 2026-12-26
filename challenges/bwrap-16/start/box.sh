#!/bin/sh
bwrap --ro-bind / / --dev /dev --bind /root/work /root/work --tmpfs /root "$@"
