cat > box.sh <<'EOF'
nsjail -Mo -Q -c / -E PATH --seccomp_string 'ERRNO(1) { sethostname } DEFAULT ALLOW' -- "$@"
EOF
