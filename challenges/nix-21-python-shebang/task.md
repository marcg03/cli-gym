`hosts.py` imports `yaml`, but there is no Python here. Make the script get
a Python 3 with PyYAML from `<nixpkgs>` through a `nix-shell` shebang, so
`./hosts.py` just works.
