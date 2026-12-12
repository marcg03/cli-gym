cat > box.sh <<'EOF'
bwrap --ro-bind /nix/store /nix/store --ro-bind /run/current-system /run/current-system --ro-bind /usr /usr --ro-bind /bin /bin --dev /dev --proc /proc --tmpfs /tmp "$@"
EOF
