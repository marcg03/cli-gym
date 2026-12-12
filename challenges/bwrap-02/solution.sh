cat > box.sh <<'EOF'
bwrap --ro-bind / / --dev /dev "$@"
EOF
