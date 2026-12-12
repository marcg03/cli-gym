cat > box.sh <<'EOF'
systemd-nspawn -q -P -D /srv/ct --bind-ro=/srv/data:/data "$@"
EOF
