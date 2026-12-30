cd /sys/fs/cgroup/lab
mkdir app
cat cgroup.procs > app/cgroup.procs
echo +memory > cgroup.subtree_control
