# Answer: Transform a value on the command line

```sh
nix eval -f config.nix --apply 'c: builtins.length (builtins.attrNames c)' > out.txt
```

- `--apply FUNC` calls the function on the value before printing: quick
  one-off questions without writing a file.

**Remember:** `nix eval --apply 'x: ...'`.
