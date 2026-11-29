# Answer: Keep only the repeated lines

```sh
uniq -d events.txt > out.txt
```

- `-d` (duplicated) prints one copy of each line that is repeated.

**Remember:** `uniq -d` shows what repeats.
