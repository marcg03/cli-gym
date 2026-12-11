cat > box.sh <<'EOF'
nsjail -Mo -Q -c / -E PATH -B /root/work --rlimit_fsize 10 -- "$@"
EOF
