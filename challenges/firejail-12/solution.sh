cat > box.sh <<'EOF'
firejail --quiet --noprofile --private=/root/jail-home "$@"
EOF
