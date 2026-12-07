# Answer: Package a Makefile project

```nix
let pkgs = import <nixpkgs> { }; in
pkgs.stdenv.mkDerivation {
  pname = "hello";
  version = "1.0";
  src = ./src;
  makeFlags = [ "PREFIX=$(out)" ];
}
```

- mkDerivation's default phases unpack `src`, run `make`, then
  `make install`: only the install prefix had to change (it was
  /usr/local, which can't be written in a build).
- `makeFlags` go to every make call; `installFlags` only to
  `make install`. `$(out)` is make's syntax for the `out` variable.

**Remember:** Makefile project = `src` + `makeFlags = [ "PREFIX=$(out)" ]`.
