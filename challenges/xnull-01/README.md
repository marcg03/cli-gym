# Answer: Pass odd file names from find to xargs

```sh
find work -name '*.tmp' -print0 | xargs -0 rm --
```

- xargs splits its input on blanks and newlines (and reads quotes), so `my
  notes.tmp` becomes two names. `find -print0` ends each name with a NUL byte, the
  one byte a path can't hold, and `xargs -0` splits on NUL only.
- `find work -name '*.tmp' -delete` or `-exec rm -- {} +` avoid the pipe
  entirely.

**Remember:** `find ... -print0 | xargs -0 cmd` survives any file name.
