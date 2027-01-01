#!/bin/sh
systemd-run --pipe --wait -p MemoryMax=200M /root/build.sh
