cat > unshare.sh <<'EOF'
unshare -m sh -c 'mount -t tmpfs none /home && exec "$@"' sh "$@"
EOF
cat > bwrap.sh <<'EOF'
bwrap --bind / / --dev /dev --tmpfs /home "$@"
EOF
cat > systemd.sh <<'EOF'
systemd-run -P -q -E PATH -p ProtectHome=tmpfs "$@"
EOF
cat > nsjail.sh <<'EOF'
nsjail -Mo -Q -c / -E PATH -T /home -- "$@"
EOF
