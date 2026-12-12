# Answer: Start a project from a template

```sh
cd new && nix flake init -t ../templates#python
```

- `nix flake init -t FLAKE#NAME` copies a template into the current folder;
  `nix flake new DIR -t ...` makes the folder too. Templates are the
  `templates.<name>` output (`path`, `description`); `nix flake show` lists
  them. Without `-t` it uses `templates#default` from the registry.

**Remember:** `nix flake init -t flake#template`.
