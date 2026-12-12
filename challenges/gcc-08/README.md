# Answer: Build with debug info

```sh
gcc -g -o score score.c
```

- `-g` stores line numbers, variable names and types in the program. Combine
  with `-O0` (the default) so the code matches the source.

**Remember:** `-g` for debuggers.
