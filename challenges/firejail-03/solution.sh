cat > box.sh <<'EOF'
firejail --quiet --noprofile --net=none "$@"
EOF
