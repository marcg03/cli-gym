cat > unshare.sh <<'EOF'
unshare -n "$@"
EOF
cat > bwrap.sh <<'EOF'
bwrap --bind / / --dev /dev --unshare-net "$@"
EOF
cat > systemd.sh <<'EOF'
systemd-run -P -q -E PATH -p PrivateNetwork=yes "$@"
EOF
cat > podman.sh <<'EOF'
podman run --rm --network none gym-app:1 "$@"
EOF
