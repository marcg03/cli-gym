# Answer: Build and print, no link

```sh
nix build ./site#site ./site#api --no-link --print-out-paths > out.txt
```

- `nix build` takes several installables at once.
- `--print-out-paths` prints the outputs; `--no-link` skips `result`.
  Scripts use them instead of `readlink result`. `--json` gives more.

**Remember:** `nix build --no-link --print-out-paths`.
