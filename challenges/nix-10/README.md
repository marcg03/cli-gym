# Answer: Call a function from a flake

```sh
nix eval --raw .#lib.greet --apply "f: f \"$(cat name.txt)\"" > out.txt
nix eval --raw .#lib.greet --apply 'f: f "Ana"'
```

- `--apply` gets the output as its argument, so it can call functions a flake
  exports.

**Remember:** `--apply 'f: f arg'` to call a function.
