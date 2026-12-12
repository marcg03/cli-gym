# Answer: Find where a program spends its time

```sh
python3 -m cProfile -s tottime slow.py 2>/dev/null | awk '/slow.py/ {sub(/.*\(/, ""); sub(/\).*/, ""); print; exit}' > out.txt
```

- `tottime` is time in the function itself, `cumtime` includes what it calls.
  `-o prof.out` saves the data for `pstats` or snakeviz.

**Remember:** `python3 -m cProfile -s tottime`.
