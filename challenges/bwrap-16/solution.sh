cat > box.sh <<'EOF'
bwrap --ro-bind / / --dev /dev --tmpfs /root --bind /root/work /root/work "$@"
EOF
