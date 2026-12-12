cat > box.sh <<'EOF'
bwrap --ro-bind / / --dev /dev --unshare-net "$@"
EOF
