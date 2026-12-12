# Answer: Print your own format

```sh
find project -type f -printf '%s %p\n' > out.txt
```

- `-printf` prints a format of your own instead of the path. `%s` is the size,
  `%p` the path, `%f` the bare file name, `%TY-%Tm-%Td` the date it changed.
- It adds no newline: end with `\n`.

**Remember:** `-printf '%s %p\n'` prints sizes and paths.
