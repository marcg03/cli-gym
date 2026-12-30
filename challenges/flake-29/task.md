`nix eval --raw ./site#version` fails before it reaches any output, although
site/flake.nix is valid Nix. Fix the file so the command prints the version,
with `3.2` still written only once.
