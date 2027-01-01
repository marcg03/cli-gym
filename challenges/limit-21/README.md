# Answer: Limit a whole tmux session, with every pane you open in it

```sh
systemctl --user set-property --runtime work.slice MemoryMax=300M
systemd-run --user --scope --slice=work.slice tmux new-session -s work
```

- tmux: gives every pane a scope of its own, in the slice its server is in. So a limit on
  the server's scope misses the panes, and one on the slice covers them all.
- Kernel: a limit counts the group and all groups below it, so the panes share the 300 MiB.
- In a pane, `cat /proc/self/cgroup` shows `work.slice` in the path.
- If a tmux server already runs, add `-L work` to start one of your own: the old server
  would make the session in its own slice.

**Remember:** limit a whole tmux: a slice with the limit, tmux's server inside it.
