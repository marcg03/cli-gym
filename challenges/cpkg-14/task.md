`package.nix` builds a release `square`. Write `debug.nix`: the same package
built with `-g -O0` and its symbols kept, made from it with `overrideAttrs`,
without editing package.nix. Build debug.nix.

