Building the dev shell of `site` is slow, and you edit `flake.nix` often.
Make nix-direnv keep using its cached shell when `flake.nix` changes, until
you rebuild it by hand. Allow it.
