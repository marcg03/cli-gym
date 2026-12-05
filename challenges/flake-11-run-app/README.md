# Answer: Run a flake's app with arguments

```sh
nix run ./site#greet -- Marc > out.txt
```

- `nix run FLAKE#NAME` runs `apps.<system>.NAME`, or else the main program
  of `packages.<system>.NAME`; with no `#NAME`, the `default` one.
- Everything after `--` goes to the program, not to nix.

**Remember:** `nix run flake#app -- args`.
