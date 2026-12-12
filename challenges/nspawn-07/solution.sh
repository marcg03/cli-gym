cat > box.sh <<'EOF'
systemd-nspawn -q -P -D /srv/ct -U "$@"
EOF
