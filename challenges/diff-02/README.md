# Answer: Compare in unified format

```sh
diff -u old.conf new.conf > out.txt
```

- `-u` shows changes with context: `-` lines removed, `+` added, the rest
  unchanged. `@@ -1,4 +1,5 @@` says where.
- It's the format `git diff` and `patch` use.

**Remember:** `diff -u old new`.
