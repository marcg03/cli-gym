cat > box.sh <<'EOF'
bwrap --ro-bind / / --dev /dev --new-session "$@"
EOF
