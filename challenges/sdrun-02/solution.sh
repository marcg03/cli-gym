cat > box.sh <<'EOF'
systemd-run -P -q -E PATH -p ProtectSystem=strict "$@"
EOF
