# Answer: Split paths into name and folder

```sh
find music -type f -printf '%f\t%h\n' > out.txt
```

- `%f` is the last part of the path (like `basename`), `%h` what comes before it
  (like `dirname`).
- find itself turns `\t`, `\n` and `\0` into a tab, a newline and a NUL: that
  is why the format is in single quotes.

**Remember:** `%f` file name, `%h` its folder.
