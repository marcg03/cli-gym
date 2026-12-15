# Answer: List PIDs on one line with a separator

```sh
pgrep -d, -x worker > out.txt
```

- `-d` (`--delimiter`) sets what goes between PIDs (newline by default):
  `ps -p "$(pgrep -d, -x nginx)"` feeds ps a list.

**Remember:** `pgrep -d SEP`.
