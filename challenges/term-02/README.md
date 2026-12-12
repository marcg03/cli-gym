# Answer: React to a single key

```sh
saved=$(stty -g)
stty -icanon -echo min 1
key=$(dd bs=1 count=1 2>/dev/null)
stty "$saved"
```

- Without canonical mode, `read()` returns after `min` bytes instead of a
  whole line; `-echo` keeps the key off the screen.
- In bash alone: `read -rsn1 key` does the same and restores the terminal.

**Remember:** `stty -icanon min 1` to read key by key.
