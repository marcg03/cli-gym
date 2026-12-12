cat > box.sh <<'EOF'
bwrap --ro-bind / / --dev /dev --bind /root/work /root/work "$@"
EOF
