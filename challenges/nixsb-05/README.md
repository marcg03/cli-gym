# Answer: Expose a host file to the build sandbox

```sh
nix build -f build.nix --option extra-sandbox-paths /srv/gym.conf
```

- `sandbox-paths` (here added to with `extra-`) binds host paths into every
  build's sandbox, `/bin/sh` among them; `PATH=SOURCE` maps them elsewhere. The
  file isn't an input: changing it doesn't rebuild anything.

**Remember:** `--option extra-sandbox-paths PATH`.
