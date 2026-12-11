printf 'ID=gym\nNAME=gym\n' > /srv/bare/etc/os-release
cat > box.sh <<'EOF'
systemd-nspawn -q -P -D /srv/bare "$@"
EOF
