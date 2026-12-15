# Answer: Pass names with quotes through xargs

```sh
xargs -d '\n' cat < files.txt > out.txt
```

- By default xargs splits on blanks and treats `'`, `"` and `\\` as quoting, so
  `it's.txt` breaks and `my notes.txt` becomes two names. `-d '\n'` takes
  each line literally; `-0` does the same for NUL-separated input.

**Remember:** `xargs -d '\n'`: one argument per line, no quote handling.
