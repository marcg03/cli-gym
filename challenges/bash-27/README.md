# Answer: Keep a variable set inside a loop

```sh
while IFS=: read -r f n; do
    total=$((total + n))
done < <(grep -c . logs/*.log)
```

- Each part of a pipe runs in a subshell, so `total` changes in a copy that
  disappears. Feed the loop with process substitution `< <(cmd)` (or
  `shopt -s lastpipe` in scripts).

**Remember:** `cmd | while` runs in a subshell; use `< <(cmd)`.
