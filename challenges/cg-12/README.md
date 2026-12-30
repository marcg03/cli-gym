# Answer: Fix a cgroup that refuses a controller

```sh
cd /sys/fs/cgroup/lab
mkdir app
cat cgroup.procs > app/cgroup.procs     # one process: one PID
echo +memory > cgroup.subtree_control
```

- Kernel: apart from the root, a group either holds processes or hands controllers
  to its children, not both ("no internal processes"). Otherwise the processes in
  `lab` would compete with its child groups. Moving a process back into `lab` now
  fails the same way.
- With several processes, move them one at a time: a write takes one PID.
- That's why systemd's slices hold no processes: only the services and scopes in
  them do.

**Remember:** `subtree_control` is busy: move the processes to a child group.
