# Answer: Sum in parallel with a reduction

```c
#pragma omp parallel for reduction(+:sum)
```

- Each thread gets a private `sum` starting at 0; at the end they are added
  into the shared one. Other operators: `*`, `max`, `min`, `&&`, `||`, `&`, `|`, `^`.
- A shared variable written by every iteration is a race. A `critical` or
  `atomic` section would also be correct, but slow.

**Remember:** `reduction(+:var)`.
