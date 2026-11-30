# Answer: Fix a recipe that loses its cd

```make
release:
	cd dist && tar -cf ../release.tar .
```

- Each recipe line runs in its own shell, so a `cd` is gone on the next line.
  Join with `&&` (or `\`), or set `.ONESHELL:` for the whole Makefile.

**Remember:** each recipe line is a new shell.
