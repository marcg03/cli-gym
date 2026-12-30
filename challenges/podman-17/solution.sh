pid=$(podman inspect -f '{{.State.Pid}}' web)
echo /sys/fs/cgroup$(sed 's/^0:://' /proc/$pid/cgroup) > out.txt
