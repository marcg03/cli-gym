cat > box.sh <<'EOF'
setpriv --reuid=alice --regid=users --init-groups "$@"
EOF
