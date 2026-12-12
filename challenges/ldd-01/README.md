# Answer: See which libraries a program loads

```sh
ldd agent | awk '{print $1}' > out.txt
```

- ldd shows each library and the file it resolves to, recursively; `not found`
  explains `error while loading shared libraries`.
- It may run the program's loader: don't use it on untrusted files; use
  `readelf -d` there.

**Remember:** `ldd prog`; `readelf -d` for untrusted files.
