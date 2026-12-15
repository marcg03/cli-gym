# Answer: Find the newest matching process

```sh
pgrep -n -x worker > out.txt
```

- `-n` picks the newest of the matches, `-o` the oldest (by start time).
  `pkill -n` signals only that one.

**Remember:** `pgrep -n` newest, `-o` oldest.
