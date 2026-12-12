# Answer: Build with OpenMP

```sh
gcc -fopenmp -o team team.c       # clang: -fopenmp too (needs libomp)
```

- Without `-fopenmp` the compiler ignores `#pragma omp` (with a warning under
  `-Wall`) and the program runs on one thread. `_OPENMP` is defined only with it.
- It also links the runtime, libgomp.

**Remember:** `gcc -fopenmp`.
