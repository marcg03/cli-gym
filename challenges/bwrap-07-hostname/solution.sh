cat > box.sh <<'EOF'
bwrap --ro-bind / / --dev /dev --unshare-uts --hostname box "$@"
EOF
