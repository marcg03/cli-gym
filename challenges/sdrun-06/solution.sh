cat > box.sh <<'EOF'
systemd-run -P -q -E PATH -p PrivateNetwork=yes -p PrivateTmp=yes -p ProtectHome=yes -p NoNewPrivileges=yes "$@"
EOF
