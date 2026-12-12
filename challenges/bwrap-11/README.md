# Answer: Show a sandbox a file from a pipe

```sh
bwrap --ro-bind / / --dev /dev --tmpfs /etc --ro-bind-data 3 /etc/app.conf "$@" 3<<'END'
port=8080
END
```

- `--ro-bind-data FD DEST` copies what it reads from file descriptor FD into a
  read-only file (`--file FD DEST` makes it writable). Secrets never touch disk.
- The destination's folder must be writable to create the file: on a read-only
  `/etc` from `--ro-bind / /`, a `--tmpfs /etc` makes room.

**Remember:** `--ro-bind-data FD DEST` with `FD<` input.
