cat > box.sh <<'EOF'
firejail --quiet --noprofile "$@"
EOF
