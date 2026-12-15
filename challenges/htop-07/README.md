# Answer: Let htop quit by itself

```sh
htop -n 10
```

- `-n N` / `--max-iterations=N` exits after N screen updates: with the
  default delay of 1.5 s, about 15 seconds. Handy in demos and scripts.

**Remember:** `htop -n 10`.
