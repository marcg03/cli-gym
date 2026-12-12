# Answer: Compile without linking

```sh
gcc -c util.c
```

- `-c` stops after compiling: `util.o` holds machine code with unresolved names.
  Linking object files later makes the program, so big projects only recompile
  what changed.

**Remember:** `gcc -c` makes `.o` files.
