# Answer: Fix an nsjail that runs out of files

```sh
nsjail -Mo -Q -c / -E PATH --rlimit_nofile 1024 -- "$@"
```

- nsjail limits a jail to 32 open files by default (`--rlimit_nofile`).
  `ulimit -n` inside shows it.

**Remember:** nsjail allows 32 open files by default.
