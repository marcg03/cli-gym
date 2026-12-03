# Answer: Parallelize a loop

```c
#pragma omp parallel for
for (int i = 0; i < N; i++)
    out[i] = sqrt((double)i);
```

- The iterations are divided among the threads; each one must be independent
  of the others. The loop variable is private to each thread.
- Build with `gcc -fopenmp ... -lm`.

**Remember:** `#pragma omp parallel for` before the loop.
