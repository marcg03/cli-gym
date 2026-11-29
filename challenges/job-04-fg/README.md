# Answer: Bring a job back to the front

```sh
sleep 900 &
jobs
fg             # then Ctrl-C
```

- `jobs` lists this shell's jobs with their numbers, `+` marking the current
  one.
- `fg` brings a job to the foreground, `fg %2` picks job 2.
- Ctrl-C sends the foreground job SIGINT, which ends most programs.

**Remember:** `jobs`, `fg`, Ctrl-C.
