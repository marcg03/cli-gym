# Answer: Back up a flake with its inputs

```sh
nix flake archive --to "file://$PWD/backup" ./app
```

- It copies the flake's own source and every locked input (recursively) to
  any store or cache, so the flake still evaluates if GitHub or a tarball
  URL goes away. Without `--to`, it just fetches them into the local store.
- `nix copy` of the flake would copy its build outputs, not its inputs.

**Remember:** `nix flake archive --to <store>` = sources of all inputs.
