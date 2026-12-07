# Answer: Write the build and install phases

```nix
buildPhase = ''
  $CC -O2 main.c util.c -o calc
'';
installPhase = ''
  mkdir -p $out/bin
  cp calc $out/bin/
'';
```

- `$CC` is the stdenv's wrapped compiler (`cc`, gcc or clang): it adds the
  include and library paths of `buildInputs` and the hardening flags.
- Phases are bash snippets; with no Makefile there is nothing for the
  default buildPhase and installPhase to do.

**Remember:** `buildPhase` with `$CC`, `installPhase` into `$out`.
