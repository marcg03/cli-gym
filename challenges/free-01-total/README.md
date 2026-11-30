# Answer: Read total memory

```sh
free -m          # -h human sizes, -s 2 repeat every 2 s
```

- Look at `available`, not `free`: the kernel uses spare memory as cache and
  gives it back on demand. `free` low with `available` high is healthy.

**Remember:** `free -h`; read `available`.
