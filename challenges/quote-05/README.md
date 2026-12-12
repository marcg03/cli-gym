# Answer: Quote your variables

```sh
f="team plan.txt"
cat "$f" > out.txt
```

- An unquoted `$f` is split at spaces after expansion: cat gets `team` and
  `plan.txt`.
- `"$f"` stays one argument, whatever it holds. Quoting every variable is the
  safe habit.

**Remember:** write `"$var"`, not `$var`.
