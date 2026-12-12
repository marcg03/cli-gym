# Answer: A Python with packages

```nix
let pkgs = import <nixpkgs> { }; in
pkgs.python3.withPackages (ps: [ ps.requests ])
```
then `nix-build env.nix` and `./result/bin/python report.py > out.txt`.

- `withPackages` makes one Python whose `sys.path` has the packages: for
  scripts, and as `packages = [ ... ]` in a mkShell. Never `pip install`
  into the store.
- One-off: `nix-shell -p "python3.withPackages (ps: [ ps.requests ])"`.

**Remember:** `python3.withPackages (ps: [ ... ])`.
