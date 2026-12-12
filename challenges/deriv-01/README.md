# Answer: Write a derivation by hand

```nix
derivation {
  name = "greeting";
  system = builtins.currentSystem;
  builder = "/bin/sh";
  args = [ "-c" "echo hello > $out" ];
}
```
then `nix-build`.

- `name`, `system` and `builder` are all a derivation needs. Nix runs the
  builder with `args`, and `$out` is the store path it must create.
- `nix-build` (here on default.nix) stays the usual command for a plain
  .nix file: `nix build -f .` is the new form.
- Evaluating writes a `.drv` file (the recipe) to the store; building runs
  it. `mkDerivation` is a big wrapper around this.

**Remember:** `derivation { name; system; builder; args; }` → `$out`.
