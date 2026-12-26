# Answer: Skip a folder wherever it appears

```sh
rg -n -g '!vendor' strcpy > out.txt
```

- `!` turns the glob into an exclusion. A name without a slash in front of it or
  inside it matches at any depth, as in `.gitignore`, and rg doesn't enter a
  folder that matches.
- `!vendor/**` is not the same: that slash ties it to the `vendor` in the current
  folder, so `src/net/vendor` would still be searched.
- Use single quotes: inside double quotes, `!` is history expansion in an
  interactive bash or zsh.

**Remember:** `-g '!name'` skips that folder at any depth.
