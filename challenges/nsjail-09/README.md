# Answer: Fix an nsjail that can't write big files

```sh
nsjail -Mo -Q -c / -E PATH -B /root/work --rlimit_fsize 10 -- "$@"
```

- nsjail sets tight rlimits by default: files of 1 MB (`--rlimit_fsize`), 32
  open files (`--rlimit_nofile`), 4096 MB of address space (`--rlimit_as`),
  600 s of CPU. `inf`, `max` or `--disable_rlimits` lift them.

**Remember:** nsjail's default file size limit is 1 MB: `--rlimit_fsize`.
