#!/bin/sh
systemctl --user set-property --runtime builds.slice MemoryMax=300M
systemd-run --user --scope --slice=builds.slice tmux new-session -d -s build ./build.sh
