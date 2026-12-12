# Answer: Find a program's loader

```sh
readelf -l agent | sed -n 's/.*interpreter: \(.*\)\]/\1/p' > out.txt
readelf -l agent | grep interpreter
```

- `-l` lists the program headers: how the file maps into memory. `INTERP` names
  the loader (`ld-linux-x86-64.so.2`) that the kernel starts first. A wrong one
  gives the confusing `No such file or directory` for a file that exists.

**Remember:** `readelf -l` INTERP.
