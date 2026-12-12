# Answer: Fuzzy-filter without the interface

```sh
fzf --filter srvjs < files.txt > out.txt
```

- `--filter` (`-f`) prints the matches, best first, and exits: fzf in scripts.
  A fuzzy match needs the letters in order, anywhere.

**Remember:** `fzf --filter query`.
