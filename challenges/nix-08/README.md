# Answer: Read a package's description

```sh
nix eval --raw -f '<nixpkgs>' jq.meta.description > out.txt
```

- `meta` holds `description`, `homepage`, `license`, `platforms`,
  `mainProgram`, `maintainers`.

**Remember:** `pkg.meta.*`.
