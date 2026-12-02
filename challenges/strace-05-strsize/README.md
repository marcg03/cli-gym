# Answer: See a whole string strace cuts short

```sh
strace -s 200 -e trace=write ./sender
```

- strace shows only the first 32 bytes of strings, then `...`. `-s N` raises
  the limit; `-x` shows non-ASCII bytes in hex.

**Remember:** `-s 200` for full strings.
