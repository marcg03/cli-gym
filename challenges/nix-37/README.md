# Answer: Get the source of a flake input

```sh
nix flake archive --json ./app | jq -r .inputs.helpers.path > out.txt
```

- `nix flake archive` copies the flake and all its inputs into the store, at the locked revisions, and `--json` prints where each one is.
- For one input: `nix flake metadata --inputs-from ./app helpers --json | jq -r .path`.
- This is the source of the flake itself. `helpers#PKG.src` would be the source of a package that the flake builds.
- The folder `helpers/` is one commit ahead, so reading it shows code that `app` doesn't use yet.

**Remember:** `nix flake archive --json` = the store path of every input's source, as locked.
