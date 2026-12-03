# Answer: Choose the number of OpenMP threads

```sh
OMP_NUM_THREADS=3 ./hello
```

- By default OpenMP starts one thread per CPU. `OMP_NUM_THREADS` overrides it
  for every parallel region; in code, `num_threads(3)` on a pragma or
  `omp_set_num_threads(3)`.
- The lines come out in any order: threads run at the same time.

**Remember:** `OMP_NUM_THREADS=n`.
