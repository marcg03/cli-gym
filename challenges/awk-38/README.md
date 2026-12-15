# Answer: Print the next-to-last field

```sh
awk '{print $(NF - 1)}' log.txt > out.txt
```

- `$` binds tighter than `-`: `$NF-1` is the last field minus one. A text
  field counts as 0, hence `-1`. `$(expr)` takes any expression.

**Remember:** `$(NF - 1)`, with parentheses.
