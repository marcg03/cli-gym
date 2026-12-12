# Answer: Find the file a program misses

```sh
strace ./app 2>&1 | grep -E 'open|ENOENT'
# openat(AT_FDCWD, "/var/lib/ledger/beef.db", O_RDONLY) = -1 ENOENT (No such file or directory)
strace -e trace=openat,stat ./app       # only those calls
mkdir -p /var/lib/ledger && touch /var/lib/ledger/beef.db
```

- `strace` prints every system call with its result. A program that fails without
  saying why usually fails right after one that returned an error: read upwards
  from the end.
- `-e trace=file` shows every call taking a path, `-o out.txt` writes to a file.

**Remember:** a vague failure: `strace prog`, look for `= -1 E...` near the end.
