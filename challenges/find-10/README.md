# Answer: Find by a folder in the path

```sh
find project -path '*/test/*' > out.txt
```

- `-name` only looks at the last part of a path. `-path` matches the whole path,
  and there `*` also matches `/`.

**Remember:** `-path '*/test/*'` matches on the whole path.
