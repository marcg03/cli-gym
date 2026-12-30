# Answer: Start a program inside a cgroup

```sh
sh -c 'echo $$ > /sys/fs/cgroup/lab/cgroup.procs; exec ./start.sh'
```

- Kernel: a new process starts in its parent's cgroup. So put the parent in first,
  and everything it starts follows.
- This is what systemd does for a service: it makes the folder, starts a process in
  it, and then runs `ExecStart=`. Children can't get out by forking or by
  detaching from the terminal.
- `echo $$ > .../cgroup.procs` in your own shell works too, but your shell stays in.

**Remember:** children inherit the cgroup: move the parent, then `exec`.
