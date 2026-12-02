# Answer: Show lines around each match

```sh
rg -A 1 'def ' src/db.py
```

- `-A N` after, `-B N` before, `-C N` both, like grep. Groups are separated by
  `--`.

**Remember:** `-A`, `-B`, `-C`.
