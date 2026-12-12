cat > box.sh <<'EOF'
capsh --drop=cap_chown -- -c 'exec "$@"' box "$@"
EOF
