cat > cgroup.sh <<'EOF'
mkdir -p /sys/fs/cgroup/gym
echo 50M > /sys/fs/cgroup/gym/memory.max
echo $$ > /sys/fs/cgroup/gym/cgroup.procs
exec "$@"
EOF
cat > scope.sh <<'EOF'
systemd-run --scope -q -p MemoryMax=50M "$@"
EOF
cat > systemd.sh <<'EOF'
systemd-run -P -q -E PATH -p MemoryMax=50M "$@"
EOF
cat > podman.sh <<'EOF'
podman run --rm --memory 50m gym-app:1 "$@"
EOF
