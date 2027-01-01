# Answer: Find out why a build in tmux ignores its memory limit

```sh
tmux new-session -d -s build 'systemd-run --user --scope -p MemoryMax=200M ./build.sh'
```

To see why, compare the groups of tmux's server and of the pane:

```sh
cat /proc/$(tmux display-message -p '#{pid}')/cgroup                   # run-....scope
cat /proc/$(tmux list-panes -t build -F '#{pane_pid}')/cgroup          # tmux-spawn-....scope
```

- tmux: it asks your user's systemd for a new scope for every pane, so that running out of
  memory in one pane doesn't take the others down. It's on purpose.
- systemd: makes that scope next to the limited one, not inside it, and with no limit.
- Kernel: a child starts in its parent's group, but can be moved out later. Then the old
  group's limit no longer counts it.
- A limit on the slice holds too, since tmux puts the panes in its server's slice.
- If a tmux server already runs, it starts the build, not your `tmux` command: a limit
  around that command would miss the build even without the new scope.

**Remember:** put the limit inside the pane, not around tmux.
