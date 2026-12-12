cat > box.sh <<'EOF'
bwrap --ro-bind / / --dev /dev --tmpfs /tmp "$@"
EOF
