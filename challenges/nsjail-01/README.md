# Answer: Run a command once in nsjail

```sh
nsjail -Mo -Q -c / -E PATH -- "$@"
```

- `-Mo` runs the command once (`-Ml` serves it on a TCP port, `-Mr` reruns it,
  `-Me` execs it without a supervisor). `-c DIR` is the root, read-only unless
  `--rw`. `-Q` keeps only fatal logs (`-q` warnings).
- By default every namespace is new (network included), the environment is
  empty, and the hostname is `NSJAIL`.

**Remember:** `nsjail -Mo -c / -- cmd`.
