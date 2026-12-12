# Answer: Start a process as PID 1 of a new namespace

```sh
unshare -pf sleep 1000 &
grep NSpid /proc/$(pgrep -fx 'sleep 1000')/status     # NSpid: 4321 1
```

- `-p` makes a new PID namespace, but only for children of `unshare`: `-f`
  (`--fork`) forks, and the child (here `sleep`) becomes PID 1 there.
- `NSpid` lists a process's PID in each nested namespace, outermost first.

**Remember:** `unshare -pf cmd`: the forked child is PID 1.
