`v1` and `v2` in `default.nix` produce the same file, yet each gets its
own store path, so everything that depends on them is built again. Change
`default.nix` so both get one and the same store path, named after what they
produce rather than how. Your Nix may need an experimental feature for it:
pass it on the command line, don't edit nix.conf.
