# Answer: Force a whole value with nix-instantiate

```sh
nix-instantiate --eval --strict config.nix > out.txt
```

- Nix is lazy: values are computed only when needed. `--eval` stops at the top
  level, `--strict` forces everything. `nix eval` always forces what it prints.

**Remember:** `nix-instantiate --eval --strict`.
