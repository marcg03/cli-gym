# Answer: Match only some columns

```sh
fzf --filter ssh --nth 2.. < procs.txt > out.txt
```

- `--nth` limits matching to some fields (`1`, `2..`, `-1`), split on spaces or
  on `--delimiter`. `--with-nth` changes what is shown.

**Remember:** `--nth fields`, `--delimiter`.
