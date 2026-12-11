cat > box.sh <<'EOF'
bwrap --ro-bind /nix/store /nix/store \
  --ro-bind /run/current-system /run/current-system \
  --bind /root/work /root/work --chdir /root/work \
  --dev /dev --proc /proc --tmpfs /tmp \
  --unshare-pid --unshare-net --die-with-parent "$@"
EOF
