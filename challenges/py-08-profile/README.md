# Answer: Find where a program spends its time

```sh
python3 -m cProfile -s tottime slow.py
```

- `tottime` is time in the function itself, `cumtime` includes what it calls.
  `-o prof.out` saves the data for `pstats` or snakeviz.

**Remember:** `python3 -m cProfile -s tottime`.
