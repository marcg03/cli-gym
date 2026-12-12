cat > box.sh <<'EOF'
systemd-run -P -q -E PATH -p DynamicUser=yes "$@"
EOF
