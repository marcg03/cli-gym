cat > box.sh <<'EOF'
bwrap --ro-bind / / "$@"
EOF
