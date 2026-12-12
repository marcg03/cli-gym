# Answer: Search a flake's packages

```sh
nix search ./site format
```
then write the names it lists to out.txt (it shows each as
`packages.x86_64-linux.NAME`).

- `nix search FLAKE REGEX...` matches names and descriptions; all
  regexes must match, `--exclude` drops matches, `--json` for scripts.
  Usual: `nix search nixpkgs ripgrep`.

**Remember:** `nix search flake regex`.
