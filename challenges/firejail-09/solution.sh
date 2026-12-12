cat > box.sh <<'EOF'
firejail --quiet --noprofile --caps.drop=all "$@"
EOF
