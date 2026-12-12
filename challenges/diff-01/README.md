# Answer: Compare two files

```sh
diff old.conf new.conf > out.txt
```

- Lines with `<` come from the first file, `>` from the second. `1c1` means line
  1 changed, `4a5` a line added after line 4, `d` deleted.
- diff exits with 1 when the files differ, 0 when they're the same.

**Remember:** `diff old new`.
