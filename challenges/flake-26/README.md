# Answer: A package the build can't find

```nix
packages.${system}.hello = derivation { ... };
```

- The system level was missing. The error lists the places Nix looked:
  `packages.x86_64-linux.hello`, `legacyPackages.x86_64-linux.hello`, `hello`.
- `nix flake check` words the same mistake differently: "'hello' is not a valid
  system type", because it reads the first level under `packages` as systems.
- Outputs that get built or run have a system level (`packages`, `devShells`,
  `apps`, `checks`, `formatter`). `overlays`, `nixosModules`,
  `nixosConfigurations` and `templates` don't.

**Remember:** `packages.<system>.<name>`, never `packages.<name>`.
