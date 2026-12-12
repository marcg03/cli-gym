# Answer: Output runs like a staircase

```sh
stty sane       # or just: stty onlcr
```

- Programs end lines with NL only; the tty's `onlcr` flag turns it into CR NL
  so the cursor also returns to the first column. Something turned it (or all
  output processing, `opost`) off.

**Remember:** staircase output: `onlcr` is off, `stty sane`.
