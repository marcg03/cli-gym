# Answer: Balance uneven loop iterations

```c
#pragma omp parallel for schedule(dynamic, 4)
```

- `static` (the usual default): iterations split in equal blocks up front.
  Cheapest, best when every iteration costs the same.
- `dynamic, n`: threads take n at a time as they finish. `guided`: chunks
  shrink as work runs out. `runtime`: read from `OMP_SCHEDULE`.

**Remember:** `schedule(dynamic, n)` for uneven work.
