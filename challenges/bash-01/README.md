# Answer: Keep a variable inside a function

```sh
greet() {
  local name=$1
  echo "hello $name"
}
```

- Variables in bash are global by default: without `local`, greet overwrites
  the caller's name.
- `local` makes a variable that exists only while the function runs.

**Remember:** use `local` for every variable inside a function.
