# Answer: Save the first number in a file

```sh
sed -nE '/[0-9]/{s/[^0-9]*([0-9]+).*/\1/p;q}' server.log > out.txt
```

- `/[0-9]/{...}` runs the group only on a line with a digit. `q` inside it quits
  at the first such line; outside it, `s/.../p;q` would quit on line 1, match or
  not.
- `p` prints the whole line, not just the match. So the `s` must match the whole
  line and keep only the number: `[^0-9]*` eats the text before it, `.*` the rest.
- `q` is a command, not a flag of `s`: `s/.../.../pq` is an error.
- `grep -oE '[0-9]+' server.log | head -n 1` does the same. `grep -m 1` can't
  replace `head`: it stops after one line, and prints every number on it.

**Remember:** `/re/{s/.../\1/p;q}`: take a piece of the first matching line, then stop.
