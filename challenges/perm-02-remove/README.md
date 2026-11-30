# Answer: Hide a file from everyone else

```sh
chmod go-rwx secret.txt
```

- `go-rwx` takes read, write and execute away from group and others. `go=` does
  the same: set to nothing.

**Remember:** `chmod go-rwx` makes a file private.
