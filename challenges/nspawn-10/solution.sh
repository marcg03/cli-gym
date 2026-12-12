cat > box.sh <<'EOF'
systemd-nspawn -q -P -D /srv/ct --drop-capability=CAP_CHOWN "$@"
EOF
