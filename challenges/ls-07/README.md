# Answer: List the newest files first

```sh
ls -t logs > out.txt
```

- `-t` sorts by mtime (newest first); `-r` reverses (`-ltr`: newest at the
  bottom, handy on screen). With `-u` it sorts by access time, with `-c` by
  status change time.

**Remember:** `ls -t`: by modification time, newest first.
