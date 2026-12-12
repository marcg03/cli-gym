cat > box.sh <<'EOF'
nsjail -Mo -Q -c / -E PATH -u 99999 -g 99999 -- "$@"
EOF
