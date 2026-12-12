# Answer: Find what a generation points to

```sh
readlink system-3-link > out.txt
```

- A profile is a chain of symlinks: `system` -> `system-4-link` -> a store
  path. A generation is nothing more than that link.
- On NixOS: `readlink /nix/var/nix/profiles/system-3-link`, and
  `readlink /run/current-system` for the running one.

**Remember:** a generation = a `<profile>-N-link` symlink to the store.
