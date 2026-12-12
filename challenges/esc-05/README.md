# Answer: Overwrite the previous line

```sh
printf '\e[1A\e[2Kdone\n'
```

- `ESC[NA` moves the cursor up N lines (B down, C right, D left). `ESC[2K`
  erases the whole line, `ESC[K` from the cursor to its end.
- On the same line, `\r` alone goes back to its start.

**Remember:** `\e[1A` up, `\e[2K` erase line.
