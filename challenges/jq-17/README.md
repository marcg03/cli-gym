# Answer: Fold values into one

```sh
jq -c 'reduce (.[].teams[]) as $t ({}; .[$t] += 1)' users.json > out.txt
```

- `reduce SOURCE as $x (INIT; UPDATE)` runs UPDATE for each value, with `.` the
  running state. `null + 1` is `1`, so missing keys start at zero.

**Remember:** `reduce .. as $x (init; update)`.
