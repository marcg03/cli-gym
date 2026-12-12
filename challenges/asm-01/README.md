# Answer: Assemble and link by hand

```sh
as -o hello.o hello.s
ld -o hello hello.o
```

- `as` turns assembly into an object file, `ld` links object files into a
  program. With no C library, the entry point is `_start`, and the program ends
  with the `exit` system call.

**Remember:** `as -o x.o x.s`, `ld -o x x.o`.
