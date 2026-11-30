# Answer: Find what the OOM killer killed

```sh
systemctl status cruncher           # Result: oom-kill
dmesg | grep -i -A1 'out of memory' # Memory cgroup out of memory: Killed process 412 (tail) ...
journalctl -k -g 'Killed process'
```

- When memory runs out, the OOM killer picks a process (the biggest, adjusted by
  `oom_score_adj`) and kills it with SIGKILL: no error message from the program
  itself, it just vanishes.
- "Memory cgroup out of memory" means a cgroup limit (here `MemoryMax=`) was hit,
  not the machine's memory. The log line lists the process's memory (anon-rss).

**Remember:** a process that vanished: `dmesg | grep -i killed`.
