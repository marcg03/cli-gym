# Answer: Rename many files with a shell snippet

```sh
find photos -name '*.jpeg' -exec sh -c '
  for f; do mv "$f" "${f%.jpeg}.jpg"; done' sh {} +
```

- find can't edit names itself; a small shell does. Files arrive as `$1`,
  `$2`...: `for f` loops over them. The `sh` after the script fills `$0`.
- Never put `{}` inside the `sh -c` string: a name with `$(...)` or quotes
  would run as code. Spaces (`my trip.jpeg`) are safe this way.

**Remember:** `-exec sh -c '... "$f" ...' sh {} +`.
