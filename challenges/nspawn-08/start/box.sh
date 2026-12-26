#!/bin/sh
systemd-nspawn -q -P -D /srv/bare "$@"
