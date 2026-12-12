cat > box.sh <<'EOF'
firejail --quiet --noprofile --blacklist=/srv/secret "$@"
EOF
