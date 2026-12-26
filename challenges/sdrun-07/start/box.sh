#!/bin/sh
systemd-run --scope -q -p PrivateNetwork=yes "$@"
