# Answer: Extract the first number of each line

```sh
awk 'match($0, /[0-9]+/) {print substr($0, RSTART, RLENGTH)}' notes.txt > out.txt
```

- `match(s, /re/)` returns where the leftmost match starts (0 if none) and
  sets RSTART and RLENGTH. `substr(s, start, len)` counts from 1.
- `grep -o` would print every number on a line, not just the first.

**Remember:** `match()` sets RSTART and RLENGTH; `substr()` cuts it out.
