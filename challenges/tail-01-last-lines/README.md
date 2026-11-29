# Answer: Keep the last lines

```sh
tail -n 3 queue.txt > out.txt
```

- `tail` prints the end of a file, 10 lines unless you say otherwise.
- `tail -f file` keeps printing new lines as they're added: the way to watch a log.

**Remember:** `tail -n N` keeps the last N lines.
