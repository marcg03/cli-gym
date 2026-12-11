cat > box.sh <<'EOF'
firejail --quiet --noprofile --whitelist=/root/work "$@"
EOF
