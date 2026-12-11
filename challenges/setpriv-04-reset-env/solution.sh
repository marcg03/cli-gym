cat > box.sh <<'EOF'
setpriv --reuid=nobody --regid=nogroup --clear-groups --reset-env "$@"
EOF
