# Answer: Count matching processes

```sh
pgrep -c -x worker > out.txt
```

- `-c` (`--count`) prints the number of matches (0 and exit status 1 if
  none). `pgrep -x worker | wc -l` is the long way.

**Remember:** `pgrep -c`: count.
