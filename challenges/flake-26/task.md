`nix build ./site#hello` says the flake does not provide `hello`, though it is
right there in site/flake.nix. Fix the flake so the build works and
`nix flake check ./site` passes without warnings.
