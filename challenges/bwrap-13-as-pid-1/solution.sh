cat > box.sh <<'EOF'
bwrap --ro-bind / / --dev /dev --unshare-pid --proc /proc --as-pid-1 "$@"
EOF
