# Answer: Capture a variable's value now

```make
GREETING := hello $(NAME)
```

- `=` is expanded every time it is used (late), so it sees the last `NAME`.
  `:=` expands once, at definition. `?=` sets only if unset, `+=` appends.

**Remember:** `=` late, `:=` now, `?=` default.
