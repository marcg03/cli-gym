# Answer: Compare two terminal types

```sh
infocmp -d xterm-256color foot > out.txt
```

- `-d` lists only the capabilities that differ, each with both values (`F` is
  false, `NULL` absent). `-c` lists the ones they share.
- Useful before falling back to `TERM=xterm-256color`: it shows what you lose.

**Remember:** `infocmp -d A B`.
