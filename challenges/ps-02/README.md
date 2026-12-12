# Answer: Kill processes by exact name

```sh
pkill -x worker
```

- `pkill worker` matches names *containing* `worker`, so `worker-monitor` dies
  too. `-x` needs an exact match. Check first with `pgrep -a`.

**Remember:** `pkill -x name`; preview with `pgrep -a`.
