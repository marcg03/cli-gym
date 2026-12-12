# Answer: Set warmup and run counts

```sh
hyperfine --warmup 3 --runs 7 --export-json out.json ./query.sh
```

- Warmup runs fill caches and are not measured. `-r` fixes the count, `-m`
  sets a minimum. `--prepare 'cmd'` runs before each timing (clear a cache).

**Remember:** `-w 3 -r 7`, `--prepare`.
