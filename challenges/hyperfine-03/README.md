# Answer: Benchmark across parameter values

```sh
hyperfine -L n 1000,10000,100000 './sort.sh {n}'
hyperfine -P n 1 5 './job.sh {n}'        # range 1..5
```

- `-L name a,b,c` lists values, `-P name lo hi` scans a range; `{name}` is
  replaced in the command. Shows how time grows with input size.

**Remember:** `-L n a,b,c` / `-P n 1 5` with `{n}`.
