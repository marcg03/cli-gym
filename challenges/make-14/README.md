# Answer: Use a shell variable in a recipe

```make
list:
	@for f in *.txt; do echo $$f; done
```

- make expands `$f` itself (as the variable `f`, empty) before the shell sees
  it. `$$` passes a literal `$` to the shell.

**Remember:** `$$var` for shell variables.
