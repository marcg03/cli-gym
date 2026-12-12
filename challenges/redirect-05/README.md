# Answer: Save output and errors together

```sh
cat a.txt missing.txt b.txt > out.txt 2>&1
```

- `2>&1` means "send standard error wherever standard output goes right now".
- Redirections are read left to right, so the order matters. `> out.txt 2>&1`
  points stdout at the file, then stderr at the same place.
- `2>&1 > out.txt` points stderr at the screen (where stdout still went), then
  only stdout at the file.

**Remember:** `> file 2>&1`, in that order.
