# Answer: Find a bad memory access

```sh
valgrind ./fill
```

- `Invalid read/write of size N` is an access outside allocated memory, with the
  stack of where it happened and where the block was allocated.

**Remember:** valgrind names the access and its size.
