# Answer: Do arithmetic in the shell

```sh
echo $((17 * 23 - 1)) > out.txt
```

- `$(( ))` evaluates integer arithmetic: `+ - * / %` and brackets.
- Inside it, variables need no `$`: `$((count + 1))`.
- Only whole numbers: `$((7 / 2))` is 3.

**Remember:** `$((a * b))` does integer math.
