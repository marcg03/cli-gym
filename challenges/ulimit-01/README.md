# Answer: Read the open-file limit

```sh
ulimit -n > out.txt
```

- `ulimit -a` shows all limits: `-n` open files, `-u` processes, `-c` core
  file size, `-s` stack. `Too many open files` errors mean `-n` was hit.

**Remember:** `ulimit -a`, `-n` open files.
