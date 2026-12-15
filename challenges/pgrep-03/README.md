# Answer: Find the oldest matching process

```sh
pgrep -o -x worker > out.txt
```

- `-o` (`--oldest`) picks the earliest started match: usually a service's
  parent process, whose children came later.

**Remember:** `pgrep -o` oldest.
