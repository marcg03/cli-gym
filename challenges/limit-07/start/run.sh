#!/bin/sh
systemd-run --scope -p MemoryMax=200M ./build.sh
