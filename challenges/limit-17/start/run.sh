#!/bin/sh
systemd-run --scope -u build -p RuntimeMaxSec=1 ./build.sh
