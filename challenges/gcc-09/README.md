# Answer: Build an optimized program

```sh
gcc -O2 -o score score.c
```

- `-O0` none (default, best for debugging), `-O1`, `-O2` (the usual release
  level), `-O3` more aggressive, `-Os` small.

**Remember:** `-O2` for release builds.
