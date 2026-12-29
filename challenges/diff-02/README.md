# Answer: Compare in unified format

```sh
diff -u old.conf new.conf > out.txt
```

- `-u` shows changes with context: `-` lines removed, `+` added, the rest
  unchanged.
- `@@ -1,4 +1,5 @@`: old file from line 1, 4 lines; new file from line 1,
  5 lines. The counts include the unchanged lines.
- It's the format `git diff` and `patch` use.

**Remember:** `diff -u old new`.
