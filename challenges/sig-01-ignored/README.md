# Answer: Find which signal a process ignores

```sh
grep Sig /proc/<PID>/status
# SigBlk: 0000000000000000    blocked: held back until unblocked
# SigIgn: 0000000000000800    ignored: thrown away
# SigCgt: 0000000000000000    caught: a handler runs
```

- Each is a bit mask: bit n-1 is signal n. 0x800 is bit 11, signal 12: SIGUSR2
  (`kill -l 12`).
- Ignored signals stay ignored across exec: `trap '' USR2` in the script still
  holds in `sleep`. Handlers don't survive exec.
- Linux only: `/proc`. POSIX: ignore, block, catch.

**Remember:** `grep Sig /proc/PID/status`, bit n-1 = signal n.
