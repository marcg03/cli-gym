cat > box.sh <<'EOF'
bwrap --ro-bind / / --dev /dev --proc /proc --unshare-all "$@"
EOF
