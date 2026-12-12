# Answer: Format numbers with printf

```sh
printf '%05d\n' $(cat ids.txt) > out.txt
```

- printf repeats its format for leftover arguments: one line per number here.
- `%d` integer, `%s` string, `%5.2f` decimal; `%05d` pads with zeros to 5.
- Unlike echo, it adds no newline unless you write `\n`.

**Remember:** `printf 'format' args...` reuses the format.
