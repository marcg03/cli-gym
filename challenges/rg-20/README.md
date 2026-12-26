# Answer: An excluded folder that comes back

```sh
rg -n -g '**/tests/**' -g '!vendor' TODO > out.txt
```

- When several globs match the same path, the last one wins. `tests/vendor`
  matches both, so the include that came second brought it back.
- Put the broad include first and the exclusions after it.

**Remember:** the last matching `-g` wins, so exclusions go last.
