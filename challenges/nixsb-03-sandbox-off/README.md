# Answer: Build once without the sandbox

```sh
nix build -f build.nix --option sandbox false
# legacy: nix-build build.nix --option sandbox false (or --no-sandbox)
```

- `--option NAME VALUE` overrides a `nix.conf` setting for one command. Only
  root or trusted users may turn the sandbox off; the result is then impure:
  another machine may build something else.

**Remember:** `--option sandbox false` for one build.
