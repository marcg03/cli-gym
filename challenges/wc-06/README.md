# Answer: Count lines when the last has no newline

```sh
grep -c '' data.txt > out.txt
```

- `wc -l` counts `\n` bytes, so a last line without a newline doesn't count.
  `grep -c ''` counts lines, a final unterminated one included; so does
  `awk 'END {print NR}'`.

**Remember:** `wc -l` counts newline characters.
