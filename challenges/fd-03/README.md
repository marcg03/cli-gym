# Answer: Find only folders

```sh
fd -t d > out.txt
```

- `-t f` files, `-t d` folders, `-t l` links, `-t x` executables, `-t e` empty.
  fd prints folders with a trailing `/`.

**Remember:** `fd -t d`.
