# Answer: List matching processes with their command lines

```sh
pgrep -a -x worker > out.txt
```

- `-a` (`--list-full`) adds the command line, `-l` only the name. `-x` makes
  the pattern match the whole name, so `worker-monitor` stays out.

**Remember:** `pgrep -a`: PID and full command line.
