cat > box.sh <<'EOF'
firejail --quiet --noprofile --hostname=box "$@"
EOF
