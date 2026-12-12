# Answer: An input that isn't a flake

```nix
inputs.motd = { url = "path:./motd-src"; flake = false; };
```

- `flake = false` fetches the source as is (and locks it) without looking
  for a flake.nix: the way to pin a plain repository, a dotfiles folder,
  or a project that has no flake.
- The input is then just a path: `"${motd}/motd.txt"`.

**Remember:** non-flake source? `flake = false`.
