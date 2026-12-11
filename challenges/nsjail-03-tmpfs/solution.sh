cat > box.sh <<'EOF'
nsjail -Mo -Q -c / -E PATH -T /tmp -- "$@"
EOF
