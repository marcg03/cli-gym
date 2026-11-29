# Answer: Fall back to a default value

```sh
echo "${color:-blue}" > out.txt
```

- `${var:-default}` gives the default when var is unset or empty, without
  changing var.
- `${var:=default}` also assigns it, and `${var:?message}` stops with an error.
  Scripts use them for optional settings: `port=${PORT:-8080}`.

**Remember:** `${var:-default}`.
