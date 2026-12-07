`nix-build` fails: `pkg-config: command not found`. The Makefile asks
pkg-config for zlib's flags. Fix `default.nix` (zlib is already there).

