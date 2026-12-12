cat > box.sh <<'EOF'
firejail --quiet --noprofile --private-dev "$@"
EOF
