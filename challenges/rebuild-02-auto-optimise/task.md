In `configuration.nix`, make Nix hard-link identical files in the store on every
build, so the store never holds them twice.

