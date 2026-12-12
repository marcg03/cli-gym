# Answer: Run make in another folder

```sh
make -C server
```

- `-C dir` changes into the folder first, like `cd server && make`. `-f file`
  uses another Makefile name.

**Remember:** `make -C dir`.
