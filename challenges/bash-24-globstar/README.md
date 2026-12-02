# Answer: Match files at any depth with a glob

```sh
shopt -s globstar
files=(docs/**/*.md); echo "${#files[@]}"
```

- With `globstar`, `**` matches any number of folders (including none). Off by
  default in bash; on by default in zsh.

**Remember:** `shopt -s globstar`; `**/*.md`.
