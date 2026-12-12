cat > box.sh <<'EOF'
firejail --quiet --noprofile --read-only=/srv "$@"
EOF
