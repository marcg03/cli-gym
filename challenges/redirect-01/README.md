# Answer: Add to the end of a file

```sh
cat today.txt >> log.txt
```

- `>>` sends standard output to the end of a file, creating it if needed.
- `>` would empty `log.txt` first and lose the old lines.

**Remember:** `>` replaces, `>>` appends.
