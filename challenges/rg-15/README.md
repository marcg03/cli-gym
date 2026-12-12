# Answer: Count matches, not lines

```sh
rg --count-matches TODO src | sort > out.txt
```

- `-c` counts matching *lines*; `--count-matches` counts every match. Files
  with no match are left out. Output order varies (parallel search): `--sort
  path` or pipe to `sort`.

**Remember:** `-c` lines, `--count-matches` matches.
