cat > .ssh/config <<'EOF'
Host prod
    HostName 10.0.4.20
    User deploy

Host build
    HostName 10.0.7.5

Host *
    User root
    ServerAliveInterval 30
EOF
