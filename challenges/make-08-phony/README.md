# Answer: Fix a target that never runs

```make
.PHONY: clean
```

- make treats a target as a file. `.PHONY:` marks targets that are actions, not
  files, so they always run: `clean`, `test`, `install`, `all`.

**Remember:** `.PHONY:` for action targets.
