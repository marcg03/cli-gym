# Answer: Sign store paths

```sh
nix store sign -k key.sec -r ./result
```

- Machines accept substitutes only when signed by a key in their
  `trusted-public-keys`. Make one with `nix key generate-secret --key-name
  name-1 > key.sec` and give the others
  `nix key convert-secret-to-public < key.sec`.
- Check with `nix path-info --sigs ./result`. On NixOS, `nix.settings.secret-key-files`
  signs everything you build.

**Remember:** `nix store sign -k <key> -r <path>`.
