# Answer: Filter a system call in nsjail

```sh
nsjail -Mo -Q -c / -E PATH --seccomp_string 'ERRNO(1) { sethostname } DEFAULT ALLOW' -- "$@"
```

- nsjail's policies are in Kafel, a small language compiled to seccomp BPF:
  `ACTION { calls } DEFAULT ACTION`, with `ALLOW`, `KILL`, `ERRNO(n)`, `LOG`.
  `-P FILE` reads one from a file.

**Remember:** `--seccomp_string 'ERRNO(1) { call } DEFAULT ALLOW'`.
