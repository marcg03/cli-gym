# Answer: Ask terminfo for the color count

```sh
tput colors > out.txt
```

- `tput NAME` prints the value of a terminfo capability for `$TERM` (`-T type`
  for another one): `colors` is a number, 8, 256 or 16777216.
- It only says what the entry claims: `foot` says 256 though foot does 24-bit
  color, which it announces in `$COLORTERM`.

**Remember:** `tput colors`.
