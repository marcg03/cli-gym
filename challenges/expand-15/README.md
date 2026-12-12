# Answer: Guard a command substitution

```sh
if (( $(wc -l < queue.txt) > 10 )) && (( $(bash flush.sh) > 0 )); then
```

- The shell expands the whole `(( ))` expression before evaluating it, so
  `$(bash flush.sh)` ran even though `4 > 10` was already false: the `&&`
  inside `(( ))` short-circuits the arithmetic, not the expansion.
- `&&` between commands does stop the right side from being expanded or run.

**Remember:** `(( a && $(cmd) ))` always runs cmd; guard with `(( a )) && ...`.
