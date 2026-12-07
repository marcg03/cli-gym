# Answer: A library dependency

```nix
buildInputs = [ pkgs.zlib ];
```

- There is no /usr/include in a build: every library must be an input.
  The compiler wrapper adds `-I` and `-L` for each of `buildInputs`
  (their `dev` output for headers), and the binary gets an rpath to it.
- With callPackage style, it is an argument: `{ stdenv, zlib }:`.

**Remember:** libraries go in `buildInputs`.
