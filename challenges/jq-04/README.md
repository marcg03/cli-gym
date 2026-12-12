# Answer: Keep elements that match

```sh
jq -r '.[] | select(.age > 30) | .name' users.json > out.txt
```

- `|` feeds each output to the next filter. `select(cond)` passes the input on
  only if the condition is true.

**Remember:** `select(cond)`.
