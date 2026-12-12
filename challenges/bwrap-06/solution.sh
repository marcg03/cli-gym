cat > box.sh <<'EOF'
bwrap --ro-bind / / --dev /dev --unshare-pid --proc /proc "$@"
EOF
