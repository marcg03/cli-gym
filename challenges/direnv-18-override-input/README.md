# Answer: Override a dev shell's input from the registry

```sh
# site/.envrc
watch_file ~/.config/nix/registry.json
use flake . --override-input toolkit toolkit
```

- Arguments after the flake ref go to `nix print-dev-env`, so any flake flag
  works. `--override-input toolkit toolkit` takes the input from the
  registry entry `toolkit` (`flake:toolkit`) without touching the lock.
- nix-direnv rebuilds only when a watched file is newer than its cache:
  flake.nix, flake.lock and what you `watch_file`. The registry is not one,
  so watch it: `~/.config/nix/registry.json` (user, `nix registry add`) or
  `/etc/nix/registry.json` (system, NixOS `nix.registry`).

**Remember:** flags after `use flake .`; `watch_file` what nix-direnv can't see.
