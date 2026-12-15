# Answer: Print the line numbers of matches

```sh
sed -n '/TODO/=' main.c > out.txt
```

- `=` writes the current line number and a newline. With `-n` nothing else is
  printed. `sed -n '$='` counts lines like `wc -l`.

**Remember:** `=` prints the line number.
