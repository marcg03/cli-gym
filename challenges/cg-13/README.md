# Answer: Pause every process of a cgroup

```sh
echo 1 > /sys/fs/cgroup/lab/cgroup.freeze     # 0 to resume
grep frozen /sys/fs/cgroup/lab/cgroup.events
```

- Kernel: the whole subtree stops, and processes can't notice or refuse. With
  `SIGSTOP`, the parent is told and you have to find every process yourself.
- `systemctl freeze UNIT` and `systemctl thaw UNIT` do this for a unit.

**Remember:** `echo 1 > cgroup.freeze`; `systemctl freeze`.
