# Answer: Find the process using the most memory

```sh
ps -eo pid= --sort=-rss | head -1 | tr -d ' ' > out.txt
ps -eo pid,rss,cmd --sort=-rss | head
top          # then M to sort by memory
```

- RSS is the memory a process has in RAM now. VSZ (virtual) also counts what it
  reserved but never touched, and is often huge for nothing.
- Shared libraries count in every process's RSS: `smem` or `/proc/PID/smaps_rollup`
  (Pss) splits them fairly.

**Remember:** `ps --sort=-rss`, or `top` then `M`.
