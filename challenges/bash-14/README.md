# Answer: Format numbers with printf

```sh
printf '%05d\n' $(cat ids.txt) > out.txt
```

- printf runs once and loops inside: while arguments are left over, it starts
  the format again with the next ones. One `%d` takes one number, so five
  numbers go through the format five times.
- The shell makes the separate arguments: it splits the unquoted `$(...)` at
  spaces and newlines. In quotes, all the numbers would be one argument.
- `%d` integer, `%s` string, `%5.2f` decimal; `%05d` pads with zeros to 5.
- Unlike echo, it adds no newline unless you write `\n`.

**Remember:** `printf 'format' args...` runs once and loops over the format until the arguments run out.
