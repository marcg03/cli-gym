# Answer: Swap an input for one command

```sh
nix eval --raw ./app#url --override-input config ./app/config-dev > out.txt
```

- `--override-input NAME REF` replaces one input for this command only; the
  lock file isn't written. Handy to test a local checkout of a dependency
  (`--override-input nixpkgs ~/src/nixpkgs`).
- To change it for good: edit `inputs.config.url` and `nix flake update config`.

**Remember:** `--override-input name ref` = try another input once.
