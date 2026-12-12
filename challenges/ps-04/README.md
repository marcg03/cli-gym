# Answer: Find the process using the most memory

```sh
ps -eo pid=,rss= --sort=-rss | head -n 1 | awk '{print $1}' > out.txt
ps -eo pid,rss,comm --sort=-rss | head
```

- `--sort=-rss` sorts by resident memory, biggest first; `-%cpu` by CPU.
  `top -o %MEM` does the same live.

**Remember:** `ps --sort=-rss` / `-%cpu`.
