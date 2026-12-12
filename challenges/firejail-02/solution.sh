cat > box.sh <<'EOF'
firejail --quiet --noprofile --private "$@"
EOF
