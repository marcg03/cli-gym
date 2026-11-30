# Answer: Test a pattern on a name with spaces

```sh
if [[ $f == *.txt ]]; then
```

- In `[ ]`, an unquoted `$f` splits on spaces and `*.txt` is a file glob. `[[ ]]`
  doesn't split, and the right side of `==` is a pattern (quote it to compare
  literally). `=~` does regex.

**Remember:** `[[ $f == *.txt ]]` patterns; no splitting.
