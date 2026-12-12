# Answer: Combine conditions

```sh
awk '$2 == "support" && $3 < 2500' staff.txt > out.txt
```

- `&&` (and) needs both conditions true, `||` (or) needs either, `!` negates one.
- Use brackets when mixing them: `($2 == "a" || $2 == "b") && $3 > 0`.

**Remember:** `&&` and `||` combine conditions.
