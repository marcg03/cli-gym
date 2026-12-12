cat > box.sh <<'EOF'
nsjail -Mo -Q -c / -E PATH -N -- "$@"
EOF
