# Answer: Archive the files named in a list

```sh
tar -cf pick.tar -T files.txt
tar -tf pick.tar > out.txt
```

- `-T FILE` reads the names to archive from FILE (`-T -` from stdin). With
  `--null` the list is NUL-separated: `find ... -print0 | tar --null -T - -cf
  x.tar`.

**Remember:** `tar -T FILE` (`--files-from`).
