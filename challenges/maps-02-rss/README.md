# Answer: Read a process's resident memory

```sh
ps -o pid,vsz,rss,comm -p <PID>     # in KiB
grep -E 'VmSize|VmRSS' /proc/<PID>/status
```

- VSZ is all the address space mapped, used or not. RSS is what is in RAM now,
  counting shared library pages in full for every process (PSS in
  `/proc/PID/smaps_rollup` splits them fairly).
- Linux only: `/proc`.

**Remember:** `ps -o rss,vsz`: RSS is in RAM, VSZ is mapped.
