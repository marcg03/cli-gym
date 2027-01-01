#!/bin/sh
systemd-run --user --scope -p MemoryMax=200M tmux new-session -d -s build ./build.sh
