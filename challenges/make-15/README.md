# Answer: Stop a folder from forcing rebuilds

```make
build/app: main.c | build
```

- Prerequisites after `|` must exist first but their timestamps are ignored.
  Folders are the classic case: their mtime changes with every file written
  inside.

**Remember:** `target: deps | order-only`.
