# Answer: Keep the first lines

```sh
head -n 3 queue.txt > out.txt
```

- `head` prints the start of a file: the first 10 lines unless you say otherwise.
- `-n 3` asks for 3 lines. `head -3` is an older way to write the same.

**Remember:** `head -n N` keeps the first N lines.
