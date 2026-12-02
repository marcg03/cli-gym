`app` from `pkgs.nix` is gone from the store, but the binary cache in `cache`
has it. Copy it back from there. Its paths are not signed, and you trust this
cache.

