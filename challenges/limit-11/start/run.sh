#!/bin/sh
systemd-run --scope -p MemoryMax=200M ./dump.sh | ./pack.sh
