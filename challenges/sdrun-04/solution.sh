cat > box.sh <<'EOF'
systemd-run -P -q -E PATH --uid=nobody "$@"
EOF
