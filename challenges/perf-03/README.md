# Answer: Measure run-to-run variation

```sh
perf stat -r 5 -o out.txt ./hot
perf stat -r 5 ./hot
```

- `-r N` runs N times and prints each count with `( +- x% )`. A high spread
  means a single timing is not worth comparing.

**Remember:** `perf stat -r N` for variance.
