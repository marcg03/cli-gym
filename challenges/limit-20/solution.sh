cat > run.sh <<'EOF'
#!/bin/sh
tmux new-session -d -s build 'systemd-run --user --scope -p MemoryMax=200M ./build.sh'
EOF
