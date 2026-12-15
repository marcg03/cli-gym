# Answer: Make htop mark new and ended processes

```sh
htop -H
```

- `-H` / `--highlight-changes[=SECONDS]` colors new processes green and
  exited ones red for a while (default 5 s).
- Careful: inside htop, `H` is something else (hide userland threads).
- Saved to htoprc when htop quits.

**Remember:** `htop -H` highlights changes.
