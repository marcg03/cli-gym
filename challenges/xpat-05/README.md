# Answer: Filter files by glob in rg

```sh
rg TODO -g '*.py' proj
```

- `rg -g` takes a gitignore-style glob: without a `/` it matches the name at any
  depth, so `*.py` finds `proj/pkg/util.py`. A shell glob `proj/*.py` only covers
  one folder, and `**` in bash needs `shopt -s globstar`.
- `-g '!*.md'` excludes; `-t py` is the built-in type for Python files. When
  the output is not a terminal rg prints `path:line` already.

**Remember:** `rg PATTERN -g '*.py'`: a gitignore-style glob, any depth.
