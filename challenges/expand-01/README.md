# Answer: Store a value in a variable

```sh
name=Ana
echo "hello $name" > out.txt
```

- `name=Ana` sets a variable. No spaces around `=`: `name = Ana` runs a command
  called `name`.
- `$name` is replaced by its value before the command runs. That's expansion.

**Remember:** `var=value`, then `$var`.
