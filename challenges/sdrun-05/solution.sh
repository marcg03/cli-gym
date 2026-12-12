cat > box.sh <<'EOF'
systemd-run -P -q -E PATH --same-dir "$@"
EOF
