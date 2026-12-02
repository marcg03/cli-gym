# Answer: Link a library

```sh
gcc -o root root.c -lm
```

- `-lNAME` links `libNAME`: `-lm` is libm, `-lpthread`, `-lz`... `-L dir` adds a
  folder to search. Put `-l` after the files that need it.

**Remember:** `-lm` links libm, after the sources.
