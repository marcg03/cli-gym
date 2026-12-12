# Answer: A shell with the package's build environment

```nix
let pkgs = import <nixpkgs> { }; in
pkgs.mkShell {
  inputsFrom = [ (import ./default.nix) ];
  packages = [ pkgs.gdb ];
}
```
then `nix-shell` (or as `devShells.<system>.default`, `nix develop`).

- `inputsFrom` merges the build inputs of other packages; `packages` adds
  tools. Inside, `$CC`, pkg-config and the hardening flags are the
  package's, so `make` works as in the build.
- `nix develop .#pkg` also works on a package itself, phases included
  (`buildPhase` runs its build step).

**Remember:** `mkShell { inputsFrom = [ pkg ]; packages = [ ... ]; }`.
