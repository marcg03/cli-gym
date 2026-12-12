# Answer: Replay a recording faster

```sh
scriptreplay -T demo.tm -d 5 demo.log
```

- `scriptreplay` writes the typescript to your terminal with the recorded
  delays; `-d N` (divisor) divides them by N, `-m S` caps each pause at S
  seconds.

**Remember:** `scriptreplay -T timing -d 5 log`.
