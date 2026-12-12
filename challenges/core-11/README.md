# Answer: Name the signal from an exit status

```sh
kill -l 139          # SEGV
```

- A shell reports a process killed by signal N as exit status 128 + N.
  `kill -l` accepts such a status and names the signal.
- The crash ones: 132 ILL, 133 TRAP, 134 ABRT, 135 BUS, 136 FPE, 139 SEGV. And
  137 KILL (often the OOM killer), 143 TERM. Statuses up to 128, like 1 and 2,
  are the program's own exit codes.

**Remember:** `kill -l 139`; status 128 + N = signal N.
