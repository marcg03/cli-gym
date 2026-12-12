# Answer: Create nested folders

```sh
mkdir -p 2026/11/30
```

- `-p` creates the missing parents and doesn't complain if the folder exists,
  so it's safe in scripts.

**Remember:** `mkdir -p a/b/c`.
