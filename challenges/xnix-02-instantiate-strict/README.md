# Answer: Evaluate a value fully with nix-instantiate

```sh
nix-instantiate --eval --strict servers.nix > out.txt
```

- `nix-instantiate --eval` is lazy: it evaluates only the top, so nested values
  print as `<CODE>`. `--strict` evaluates everything; `--json` also implies it
  for what it prints.
- `nix eval` is always strict: `nix eval -f servers.nix` prints the whole value,
  `--json` as JSON, `--raw` a string without quotes.

**Remember:** `nix-instantiate --eval --strict` (lazy without it); `nix eval -f` is strict.
