# OpenMP

## what
What is OpenMP?
---
Compiler pragmas (`#pragma omp ...`) and a runtime for shared-memory parallelism
in C, C++ and Fortran. Enabled with `-fopenmp`; ignored without it.

## parallel
What does `#pragma omp parallel` do?
---
Starts a team of threads that all run the next block; the original thread is
thread 0. The team joins at the end of the block.

## parallel-for
`omp parallel` vs `omp parallel for`?
---
`parallel` runs the whole block on every thread. `parallel for` splits the
following loop's iterations among the threads.

## shared-private (medium)
Which variables are shared and which private in a parallel region?
---
Variables declared outside are shared by default; those declared inside, and
the `for` loop variable, are private. `private(x)` gives each thread its own
uninitialized copy; `firstprivate(x)` initializes it from the original.

## default-none (medium)
What does `default(none)` do?
---
Makes you list every variable as `shared(...)` or `private(...)`, so an
accidental shared variable is a compile error instead of a race.

## reduction
What does `reduction(+:sum)` do?
---
Gives each thread a private `sum` starting at 0 and adds them all into the
original at the end. Fixes the race of `sum +=` in a parallel loop.

## critical-atomic (medium)
`omp critical` vs `omp atomic`?
---
`critical`: one thread at a time runs the block (a lock). `atomic`: one simple
update such as `x += y` done atomically, cheaper.

## schedule (medium)
What are the `schedule` kinds?
---
`static`: equal blocks decided up front. `dynamic, n`: threads take n
iterations at a time when free. `guided`: shrinking chunks. `runtime`: from
`OMP_SCHEDULE`.

## env
Which environment variables control OpenMP?
---
`OMP_NUM_THREADS` (team size), `OMP_SCHEDULE` (for `schedule(runtime)`),
`OMP_PROC_BIND` and `OMP_PLACES` (pinning threads to cores).

## barrier (medium)
Where are the implicit barriers?
---
At the end of `parallel`, `for`, `sections` and `single`: threads wait for all
the others. `nowait` removes it on a worksharing construct.

## single-master (hard)
`omp single` vs `omp master` (`masked`)?
---
`single`: one thread, whichever comes first, runs the block, with a barrier
after. `master`: only thread 0 runs it, no barrier.
