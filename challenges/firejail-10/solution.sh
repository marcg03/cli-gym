cat > box.sh <<'EOF'
firejail --quiet --noprofile --seccomp "$@"
EOF
