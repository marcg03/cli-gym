# Answer: Draw a progress line in place

```sh
for p in 10 20 30 40 50 60 70 80 90 100; do
    printf '\r%s%%' "$p"
    tput el            # erase the rest of the line
    sleep 0.1
done
echo
```

- `\r` moves the cursor back to the start of the line without a new line, so
  the next text overwrites it. `tput el` (`ESC[K`) clears what is left, in
  case the new text is shorter.

**Remember:** `printf '\r...'` and `tput el`.
