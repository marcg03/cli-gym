# Answer: Run a command once for many files

```sh
find data -name '*.csv' -exec ./tally.sh {} +
```

- `-exec cmd {} \;` runs once per file; `-exec cmd {} +` passes as many files
  as fit in one command line, like xargs. Much faster for many files.

**Remember:** `-exec cmd {} +` batches; `\;` one per file.
