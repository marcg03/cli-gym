sed -i 's|^total=.*|total=$(cat /sys/fs/cgroup/memory.max)|' app/start.sh
podman restart app
