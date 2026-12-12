cat > box.sh <<'EOF'
nsjail -Mo -Q -c / -E PATH --use_cgroupv2 --cgroup_mem_max 50000000 -- "$@"
EOF
