export XDG_RUNTIME_DIR=${XDG_RUNTIME_DIR:-/run/user/$UID}
systemctl --user set-property --runtime work.slice MemoryMax=300M
systemd-run --user --scope --slice=work.slice tmux new-session -d -s work
