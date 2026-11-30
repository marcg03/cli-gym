# Answer: Format numbers with printf

```sh
printf '%03d\n' 7 42 315 > out.txt
```

- printf repeats its format for leftover arguments: one line per number here.
- `%d` integer, `%s` string, `%5.2f` decimal; `%03d` pads with zeros to 3.
- Unlike echo, it adds no newline unless you write `\n`.

**Remember:** `printf 'format' args...` reuses the format.
