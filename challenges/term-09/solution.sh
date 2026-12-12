cat > ~/.tmux.conf <<'EOF'
set -g default-terminal tmux-256color
set -as terminal-features ',foot:RGB'
set -s escape-time 10
EOF
