# Answer: Read a page that isn't installed

```sh
man -l serve.1
```

- `-l` (`--local-file`) formats a file instead of looking a name up. A name with
  a slash, as in `man ./serve.1`, works too.

**Remember:** `man -l FILE`.
