cat > box.sh <<'EOF'
firejail --quiet --noprofile --private-tmp "$@"
EOF
