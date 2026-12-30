Several services run under `batch.slice`, some in a slice inside it. Save the PIDs of
all their processes, one per line, to `out.txt`. The slice's own `cgroup.procs` is
empty.
