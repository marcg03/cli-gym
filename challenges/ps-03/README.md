# Answer: Choose ps columns

```sh
ps -eo pid=,ppid=,comm= > out.txt
```

- `-e` all processes, `-o` picks columns: `pid`, `ppid`, `user`, `comm` (name),
  `args` (full command), `%cpu`, `%mem`, `rss`, `stat`, `etime`. `name=` drops
  that header.

**Remember:** `ps -eo pid,ppid,comm,args`.
