cat > box.sh <<'EOF'
nsjail -Mo -Q -c / -E PATH --rlimit_nofile 1024 -- "$@"
EOF
