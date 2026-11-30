# Answer: Name a piece of code

```sh
greet() { echo "hello $1"; }
greet Ana > out.txt
greet Ben >> out.txt
```

- `name() { ...; }` defines a function, called like any command.
- Inside it, `$1`, `$2`... are its arguments, not the script's.
- `local var=value` keeps a variable inside the function.

**Remember:** `f() { ... "$1" ...; }`, then `f arg`.
