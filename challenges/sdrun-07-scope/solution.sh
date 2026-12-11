cat > box.sh <<'EOF'
systemd-run -P -q -E PATH -p PrivateNetwork=yes "$@"
EOF
