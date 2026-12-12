cat > unshare.sh <<'EOF'
unshare -m sh -c 'mount -o remount,bind,ro / && exec "$@"' sh "$@"
EOF
cat > bwrap.sh <<'EOF'
bwrap --ro-bind / / --dev /dev "$@"
EOF
cat > systemd.sh <<'EOF'
systemd-run -P -q -E PATH -p ProtectSystem=strict "$@"
EOF
cat > podman.sh <<'EOF'
podman run --rm --read-only gym-app:1 "$@"
EOF
