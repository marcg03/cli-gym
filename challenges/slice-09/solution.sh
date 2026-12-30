find /sys/fs/cgroup/batch.slice -name cgroup.procs -exec cat {} + > out.txt
