# Answer: Find a bad memory access

```sh
valgrind ./fill 2>&1 | grep -m 1 -o 'Invalid [a-z]* of size [0-9]*' > out.txt
```

- `Invalid read/write of size N` is an access outside allocated memory, with the
  stack of where it happened and where the block was allocated.

**Remember:** valgrind names the access and its size.
