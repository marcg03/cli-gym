The dev shell of the flake in `site` uses the `toolkit` input locked in
`site/flake.lock`. Make direnv load it with the `toolkit` of your user flake
registry instead, without editing `site/flake.nix` or its lock, and load it
again whenever that registry changes. nix-direnv is set up. Allow it.
