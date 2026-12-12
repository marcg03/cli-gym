# Answer: Delete a file whose name starts with a dash

```sh
rm -- -n        # or: rm ./-n
```

- A word starting with `-` is read as an option. `--` ends the options, so every
  word after it is a name. `./-n` works with any tool, even one that doesn't
  know `--`.
- Same with grep (`grep -- -x file` or `grep -e -x`), `git checkout -- file`,
  `ssh host -- cmd`, `nix run nixpkgs#hello -- --help`.

**Remember:** `--` ends options: `rm -- -n` (or `rm ./-n`).
