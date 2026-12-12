# Answer: Pin a flake's inputs

```sh
nix flake lock
```

- `flake.lock` pins every input to an exact revision and hash, so everyone
  gets the same versions. Commands that need it create it on the fly; `lock`
  just writes it. Commit it.

**Remember:** `nix flake lock`, commit `flake.lock`.
