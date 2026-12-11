cat > box.sh <<'EOF'
bwrap --ro-bind / / --dev /dev --unshare-user --uid 1000 --gid 1000 "$@"
EOF
