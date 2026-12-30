This fails with `Device or resource busy`:

    echo +memory > /sys/fs/cgroup/lab/cgroup.subtree_control

Make it work, so that groups below `lab` can have memory limits. The process in
`lab` must keep running and stay somewhere below `lab`.
