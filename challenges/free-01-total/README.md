# Answer: Read total memory

```sh
free -m | awk '/^Mem:/ {print $2}' > out.txt
```

- Look at `available`, not `free`: the kernel uses spare memory as cache and
  gives it back on demand. `free` low with `available` high is healthy.

**Remember:** `free -h`; read `available`.
