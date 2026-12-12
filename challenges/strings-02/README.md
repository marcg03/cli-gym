# Answer: Show only long strings

```sh
strings -n 15 agent > out.txt
```

- `-n N` sets the minimum length, cutting the noise of short random runs. `-t x`
  prints each string's offset in hex.

**Remember:** `strings -n N`.
