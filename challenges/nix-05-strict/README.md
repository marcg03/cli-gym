# Answer: Evaluate a whole value

```sh
nix eval -f config.nix > out.txt
```

- Nix is lazy: values are computed only when needed. `nix eval` forces
  everything it prints. An error deep inside shows up in place as
  `«error: ...»`, with exit code 0.
- Legacy: `nix-instantiate --eval --strict config.nix`. Without `--strict`
  it stops at the top level and prints `<CODE>` for the inner values.

**Remember:** `nix eval -f file.nix` = the whole value.
