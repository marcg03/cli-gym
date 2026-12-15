# Answer: Rename paths while archiving

```sh
tar -cf app-1.0.tar --transform 's,^proj,app-1.0,' proj
tar -tf app-1.0.tar > out.txt
```

- `--transform` (`--xform`) applies a sed `s` expression to member names,
  when creating or extracting. Flags like `x` (regex extended) and `S`, `H`
  (skip symlink or hard link targets) go at the end.

**Remember:** `--transform 's,old,new,'` (sed syntax).
