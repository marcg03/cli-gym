# Answer: Count with a loop

```sh
for ((i = 1; i <= 5; i++)); do echo "step $i"; done > out.txt
```

- `for ((start; condition; step))` works like in C: arithmetic, no `$` needed.
- `for i in {1..5}` does the same for fixed numbers, and `for i in $(seq 1 "$n")`
  for a variable end.

**Remember:** `for ((i = 1; i <= n; i++))`.
