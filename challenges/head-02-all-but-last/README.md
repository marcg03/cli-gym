# Answer: Drop the last lines

```sh
head -n -2 queue.txt > out.txt
```

- With a minus sign, `head -n -2` prints everything except the last 2 lines.
- This is GNU head; other systems may not have it.

**Remember:** `head -n -N` drops the last N lines.
