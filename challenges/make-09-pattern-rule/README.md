# Answer: Build any object file with one rule

```make
%.o: %.c
	gcc -c $< -o $@
```

- `%` matches any stem. `$@` is the target, `$<` the first prerequisite, `$^`
  all of them.

**Remember:** `%.o: %.c`, `$@` target, `$<` source.
