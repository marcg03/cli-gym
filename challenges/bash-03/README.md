# Answer: Store a function's result in a variable

```sh
errors() { grep -c ERROR "$1"; }
n=$(errors app.log)
echo "app.log: $n errors" > out.txt
```

- A function hands back data by printing it. The caller captures what it prints
  with `$(...)`.
- `n=$(errors app.log)` with no spaces around `=`.

**Remember:** print the value, capture it with `var=$(f args)`.
