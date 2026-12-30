# Answer: Find the service that hit its memory limit

```sh
cd /sys/fs/cgroup/system.slice
grep oom_kill {api,mailer,indexer}.service/memory.events
echo mailer > ~/out.txt
```

- Kernel: `memory.events` counts what the limit did to the group: `max` is how often
  it was reached, `oom_kill` how many processes were killed for it.
- The kernel also logs each kill (`journalctl -k -g oom`), with the cgroup's path.
- systemd stops the whole service after such a kill, unless it has
  `OOMPolicy=continue`, as here.

**Remember:** `oom_kill` in `memory.events`.
