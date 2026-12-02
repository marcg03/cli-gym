# Answer: Evaluate a Nix file

```sh
nix eval -f config.nix > out.txt
```

- `nix eval` evaluates and prints a value. `-f FILE` (`--file`) evaluates a file,
  `--expr '...'` an expression, `.#attr` a flake output. Add an attribute path
  after `-f file` to pick part of it.

**Remember:** `nix eval -f file [attr]`.
