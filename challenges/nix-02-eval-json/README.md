# Answer: Print a value as JSON

```sh
nix eval --json -f config.nix
```

- `--json` prints JSON, ready for jq and other tools. Functions can't be
  printed.

**Remember:** `nix eval --json`.
